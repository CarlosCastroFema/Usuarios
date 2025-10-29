unit Login;

interface

uses Windows, SysUtils, Classes, Graphics, Forms, Controls, StdCtrls,
  Buttons, Db, ModuloDatos, variants, Menus, IdBaseComponent,
  IdComponent, IdTCPConnection, IdTCPClient, IdExplicitTLSClientServerBase,
  IdFTP, KAZip, ADODB, IdGlobal;

{ , DCPcrypt2, DCPblockciphers,
  DCPblowfish; }

type
  TPasswordDlg = class(TForm)
    Label1: TLabel;
    EDPassword: TEdit;
    OKBtn: TButton;
    CancelBtn: TButton;
    Label2: TLabel;
    EDUser: TEdit;
    Actualizar: TButton;
    ftp: TIdFTP;
    Label3: TLabel;
    edvercomp: TEdit;
    Label4: TLabel;
    edversis: TEdit;
    zip: TKAZip;
    sesion: TADOStoredProc;
    qrlogon: TADOQuery;
    qrversion: TADOQuery;
    Label5: TLabel;
    procedure FormShow(Sender: TObject);
    procedure ActualizarClick(Sender: TObject);
    procedure OKBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
    actualiza: boolean;
    usuario: integer;
    fvence:tdatetime;
  end;

var
  NumOp: integer;
  archivo: TextFile;

implementation

{$R *.DFM}

uses Winsock;

procedure TPasswordDlg.OKBtnClick(Sender: TObject);
var
  p: PHostEnt;
  s: array [0 .. 128] of char;
 // p2: STRING;
begin
  // secure.Reset;
  qrlogon.Active := False;
  qrlogon.Parameters.ParamByName('Login').Value := TRIM(EDUser.Text);
  qrlogon.Parameters.ParamByName('Paswd').Value := TRIM(EDPassword.Text);
  // secure.EncryptString(trim(EDPassword.Text));
  qrlogon.Active := True;
  if qrlogon.FieldByName('userid').AsVariant = NULL then
  begin
    If NumOp >= 2 then
    begin
      MessageBox(Handle, 'Password no valido el programa se cerrara',
        'Usuario no valido', MB_OK + MB_ICONSTOP);
      ModalResult := mrCancel;
    end
    else
    begin
      MessageBox(Handle, 'Password no valido teclee de nuevo',
        'Usuario no valido', MB_OK + MB_ICONSTOP);
      EDUser.SetFocus;
    end
  end
  else
  begin
    /// inicion de Session
    { Get the computer name }
    if qrlogon.FieldByName('activa').AsBoolean = False then
    begin
      MessageBox(Handle, 'Cuenta de Usuario Dasactivada', 'Cuenta no valida',
        MB_OK + MB_ICONSTOP);
      EDUser.SetFocus;

    end
    else
    begin
      usuario := qrlogon.FieldByName('Userid').AsInteger;
      fvence:=qrlogon.FieldByName('fechavpassword').AsDateTime;
      if actualiza then
      begin
        GetHostName(@s, 128);
        p := GetHostByName(@s);

        { Get the IpAddress }
        // p2 := iNet_ntoa(PInAddr(p^.h_addr_list^)^);

        DmFemalog.Derechos.Inicia(qrlogon.FieldByName('Userid').AsInteger,
          DmFemalog.fematrack,DmFemalog.getips);
        // Tinfo.Refresh;
        sesion.Parameters.ParamByName('@Session').Value := 0;
        sesion.Parameters.ParamByName('@userid').Value :=
          DmFemalog.Derechos.usuario;
        sesion.Parameters.ParamByName('@iphost').Value :=
          trim(DmFemalog.getips[0]);
        sesion.Parameters.ParamByName('@host').Value := string(p^.h_Name);
        sesion.Parameters.ParamByName('@fechainicio').Value := now;
        sesion.Parameters.ParamByName('@fechainicio').Value := now;
        sesion.Parameters.ParamByName('@fechafin').Value := now;
        sesion.Parameters.ParamByName('@todo').Value := 1;
        sesion.Parameters.ParamByName('@versionsis').Value := '62.2.1';
        sesion.ExecProc;
        DmFemalog.Derechos.sesion := sesion.Parameters.ParamByName
          ('@RETURN_VALUE').Value;
      end;
      ModalResult := mrOk;
    end;
  end;
  NumOp := NumOp + 1;
end;

procedure TPasswordDlg.FormCreate(Sender: TObject);
var
  wVersionRequested: WORD;
  wsaData: TWSAData;
begin
  NumOp := 0;
  // secure.Init('9856SDFEGH',80,NIL);
  // secure.Init('9856SDFEGH',80,NIL);
  wVersionRequested := MAKEWORD(1, 1);
  WSAStartup(wVersionRequested, wsaData);
end;

procedure TPasswordDlg.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  WSACleanup;
end;

procedure TPasswordDlg.ActualizarClick(Sender: TObject);
begin
  try
    ftp.Connect;
  except
    try
      ftp.Host := '192.168.0.204';
      ftp.Connect;
    except
      MessageBox(Handle, 'No encuentra el servidor de actualizacion', 'Error',
        MB_OK + MB_ICONSTOP);
      exit;
    end;

  end;

  ftp.Get('femacarr.zip', 'femacarr.zip', True);
  ftp.Disconnect;

  { zip.Dll_Load:=true;
    zip.ZipFileName:='femacarr.zip';
    zip.Active:=true;
    if  zip.ZipContents.Count>2 then
    begin
    zip.FSpecArgs.Add('upfema.exe');
    zip.Extract;
    end;
    zip.Active:=false;
    zip.Dll_Load:=false;
  }
  zip.Open('femacarr.zip');
  zip.Active := True;
  if zip.Entries.Count > 2 then
    zip.Entries.Items[2].ExtractToFile('upfema.exe');
  zip.Close;
  WinExec('upfema.exe', SW_SHOWNORMAL);
  Close;
end;

procedure TPasswordDlg.FormShow(Sender: TObject);
var
  version: string;
  ver, ver2: integer;
begin
  if actualiza = True then
  begin
    AssignFile(archivo, 'fematrack.ver');
    try
      reset(archivo);
      ReadLn(archivo, version);
    except
      Rewrite(archivo);
      version := '0';
    end;

    CloseFile(archivo);
    try
      ver := strtoint(version);
      edvercomp.Text := version;
    except
      ver := 0;
      edvercomp.Text := '0';
    end;

    qrversion.Active := True;
    edversis.Text := qrversion.FieldByName('versionini').AsString;
    ver2 := qrversion.FieldByName('versionini').AsInteger;
    if ver2 > ver then
    begin
      MessageBox(Handle, 'Es necesario actualizar el sistema', 'Actualiza',
        MB_OK + mb_iconinformation);
      EDUser.Enabled := False;
      EDPassword.Enabled := False;
      OKBtn.Enabled := False;
    end;

  end
  else
    Actualizar.Enabled := False;
end;

end.
