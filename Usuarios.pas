unit Usuarios;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ToolWin, ComCtrls, ExtCtrls, Grids, DBGrids, Menus, DB,
  AMUsuarios, Grupos, ModuloDatos, Modulos, Derechos, Derechosusr,
  TabCamp, Login, propcampos, KAZip, IdBaseComponent, IdComponent,
  IdTCPConnection, IdTCPClient, IdExplicitTLSClientServerBase, IdFTP, ADODB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, cxDBData, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  dxSkinsCore, dxSkinBasic, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxScrollbarAnnotations;

type
  TfrUsrManager = class(TForm)
    Splitter1: TSplitter;
    mnUsuarios: TMainMenu;
    Usuarios1: TMenuItem;
    NuevoUsuario1: TMenuItem;
    NuevoGrupo1: TMenuItem;
    Borrar1: TMenuItem;
    Salir1: TMenuItem;
    Ver1: TMenuItem;
    OrdenarporNombre1: TMenuItem;
    OrdenarporLogin1: TMenuItem;
    Politicas1: TMenuItem;
    Derechos1: TMenuItem;
    Propiedades1: TMenuItem;
    dsUsuarios: TDataSource;
    dsGrupos: TDataSource;
    Catalogo: TMenuItem;
    Modulos1: TMenuItem;
    ablasyCampos1: TMenuItem;
    PropiedadesCampos1: TMenuItem;
    PublicaUpgrade1: TMenuItem;
    zip: TKAZip;
    ftp: TIdFTP;
    Sesion: TADOStoredProc;
    qrgrupos: TFDQuery;
    qrusuarios: TFDQuery;
    dggruposDBTableView1: TcxGridDBTableView;
    dggruposLevel1: TcxGridLevel;
    dggrupos: TcxGrid;
    dggruposDBTableView1grupoid: TcxGridDBColumn;
    dggruposDBTableView1Nombre: TcxGridDBColumn;
    dggruposDBTableView1Descripcion: TcxGridDBColumn;
    dggruposDBTableView1Activo: TcxGridDBColumn;
    dgusuariosDBTableView1: TcxGridDBTableView;
    dgusuariosLevel1: TcxGridLevel;
    dgusuarios: TcxGrid;
    dgusuariosDBTableView1Userid: TcxGridDBColumn;
    dgusuariosDBTableView1Grupoid: TcxGridDBColumn;
    dgusuariosDBTableView1Login: TcxGridDBColumn;
    dgusuariosDBTableView1Nombre: TcxGridDBColumn;
    dgusuariosDBTableView1Descripcion: TcxGridDBColumn;
    dgusuariosDBTableView1Oficina: TcxGridDBColumn;
    dgusuariosDBTableView1blmaster: TcxGridDBColumn;
    dgusuariosDBTableView1tpuesto: TcxGridDBColumn;
    dgusuariosDBTableView1FechaVpassword: TcxGridDBColumn;
    dgusuariosDBTableView1Column1: TcxGridDBColumn;
    procedure PublicaUpgrade1Click(Sender: TObject);
    procedure NuevoUsuario1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Salir1Click(Sender: TObject);
    procedure Propiedades1Click(Sender: TObject);
    procedure NuevoGrupo1Click(Sender: TObject);
    procedure Modulos1Click(Sender: TObject);
    procedure Derechos1Click(Sender: TObject);
    procedure ablasyCampos1Click(Sender: TObject);
    procedure PropiedadesCampos1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dgUsuariosKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dgUsuariosExit(Sender: TObject);
    procedure dgGruposExit(Sender: TObject);
    procedure dgGruposEnter(Sender: TObject);
    procedure dgUsuariosEnter(Sender: TObject);
    procedure dgusuariosDBTableView1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dgusuariosDBTableView1KeyPress(Sender: TObject; var Key: Char);
    procedure dggruposDBTableView1KeyPress(Sender: TObject; var Key: Char);
    procedure dggruposDBTableView1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    cadbusca: string;
    tipo: integer;
  end;

var
  frUsrManager: TfrUsrManager;

implementation

uses tabcam2;
{$R *.dfm}

procedure TfrUsrManager.NuevoUsuario1Click(Sender: TObject);
var
  frMUsers: TfrMUsers;
begin
  Application.CreateForm(TfrMUsers, frMUsers);
  frMUsers.Modifica := False;
  if frMUsers.ShowModal = mrok then
  begin
    qrusuarios.Active := False;
    qrusuarios.Active := True;
  end;
  frMUsers.Destroy;
end;

procedure TfrUsrManager.FormShow(Sender: TObject);
var
  DlgLogin: TPasswordDlg;
begin
  Application.CreateForm(TPasswordDlg, DlgLogin);
  if DlgLogin.ShowModal = mrcancel then
    close;

  qrusuarios.Active := True;
  qrgrupos.Active := True;
  tipo := 1;
  DlgLogin.Destroy;
end;

procedure TfrUsrManager.Salir1Click(Sender: TObject);
begin
  close;
end;

procedure TfrUsrManager.Propiedades1Click(Sender: TObject);
var
  frMUsers: TfrMUsers;
  frMGrupos: TfrMGrupos;
begin
  if tipo = 2 then
  begin
    if qrusuarios['userid'] = null then
    begin
      exit;
    end;
    Application.CreateForm(TfrMUsers, frMUsers);
    frMUsers.Modifica := True;
    frMUsers.userid := qrusuarios.fieldbyname('userid').AsInteger;
    if frMUsers.ShowModal = mrok then
    begin
      qrusuarios.Active := False;
      qrusuarios.Active := True;
      qrusuarios.Locate('userid', frMUsers.userid, []);
    end;
    frMUsers.Destroy;
    qrusuarios.close;
    qrusuarios.Open;
  end
  else if tipo = 1 then
  begin
    if qrgrupos['grupoid'] = null then
      exit;
    Application.CreateForm(TfrMGrupos, frMGrupos);
    frMGrupos.Modifica := True;
    frMGrupos.edNombre.Text := qrgrupos.fieldbyname('nombre').AsString;
    frMGrupos.eddescrip.Text := qrgrupos.fieldbyname('descripcion').AsString;
    frMGrupos.chActivo.Checked := qrgrupos.fieldbyname('activo').AsBoolean;
    if frMGrupos.ShowModal = mrok then
    begin
      dmFemalog.fematrack2.StartTransaction;
      qrgrupos.Edit;
      qrgrupos.fieldbyname('descripcion').AsString := frMGrupos.eddescrip.Text;
      qrgrupos.fieldbyname('activo').AsBoolean := frMGrupos.chActivo.Checked;
      try
        qrgrupos.Post;
        dmFemalog.fematrack2.Commit;
      except
        dmFemalog.fematrack2.Rollback;
        Messagebox(Handle, 'Error registro no se graba', 'Error db',
          mb_ok + mb_iconstop);
        qrgrupos.Cancel;

      end;
      qrgrupos.Active := False;
      qrgrupos.Active := True;
    end;
    frMGrupos.Destroy;
  end;
end;

procedure TfrUsrManager.NuevoGrupo1Click(Sender: TObject);
var
  frMGrupos: TfrMGrupos;
begin
  Application.CreateForm(TfrMGrupos, frMGrupos);
  frMGrupos.Modifica := False;
  if frMGrupos.ShowModal = mrok then
  begin
    dmFemalog.fematrack2.StartTransaction;
    qrgrupos.Insert;
    qrgrupos.fieldbyname('nombre').AsString := frMGrupos.edNombre.Text;
    qrgrupos.fieldbyname('descripcion').AsString := frMGrupos.eddescrip.Text;
    qrgrupos.fieldbyname('activo').AsBoolean := frMGrupos.chActivo.Checked;
    try
      qrgrupos.Post;
      dmFemalog.fematrack2.Commit;
    except
      dmFemalog.fematrack2.Rollback;
      Messagebox(Handle, 'Error registro no se graba', 'Error db',
        mb_ok + mb_iconstop);
      qrgrupos.Cancel;
    end;
    qrgrupos.Active := False;
    qrgrupos.Active := True;
  end;
  frMGrupos.Destroy;
end;

procedure TfrUsrManager.Modulos1Click(Sender: TObject);
var
  frModulos: TfrModulos;
begin
  Application.CreateForm(TfrModulos, frModulos);
  frModulos.ShowModal;
  frModulos.Destroy;
end;

procedure TfrUsrManager.Derechos1Click(Sender: TObject);
var
  frDerechos: TfrDerechos;
  frDerechosUsr: TfrDerechosUsr;
begin
  if tipo = 1 then
  begin
    Application.CreateForm(TfrDerechos, frDerechos);
    frDerechos.qrDerechos.Active := False;
    frDerechos.qrDerechos.ParamByName('grupo').AsInteger :=
      qrgrupos.fieldbyname('grupoid').AsInteger;
    frDerechos.qrDerechos.Active := True;
    frDerechos.edNombre.Text := qrgrupos.fieldbyname('nombre').AsString;
    dmFemalog.fematrack2.StartTransaction;
    if frDerechos.ShowModal = mrok then
    begin
      try
        dmFemalog.fematrack2.Commit;
      except
        dmFemalog.fematrack2.Rollback;
        Messagebox(Handle, 'Error al actualizar BD', 'Error ',
          mb_ok + mb_iconerror);

        frDerechos.Destroy;
        exit;
      end;

    end
    else
    begin
      dmFemalog.fematrack2.Rollback;
    end;
    frDerechos.Destroy;
  end
  else if tipo = 2 then
  begin
    Application.CreateForm(TfrDerechosUsr, frDerechosUsr);
    frDerechosUsr.qrDerechosusr.Active := False;
    frDerechosUsr.qrDerechosusr.ParamByName('user').AsInteger :=
      qrusuarios.fieldbyname('userid').AsInteger;
    frDerechosUsr.qrDerechosusr.Active := True;
    frDerechosUsr.edLogin.Text := qrusuarios.fieldbyname('Login').AsString;
    if qrgrupos.Locate('grupoid', qrusuarios.fieldbyname('grupoid').AsInteger,
      []) = True then
      frDerechosUsr.edgrupo.Text := qrgrupos.fieldbyname('nombre').AsString;

    frDerechosUsr.qrDerechos.Active := False;
    frDerechosUsr.qrDerechos.ParamByName('grupo').AsInteger :=
      qrusuarios.fieldbyname('grupoid').AsInteger;
    frDerechosUsr.qrDerechos.Active := True;
    dmFemalog.fematrack2.StartTransaction;
    if frDerechosUsr.ShowModal = mrok then
    begin
      try
        dmFemalog.fematrack2.Commit;
      except
        Messagebox(Handle, 'Error al actualizar BD', 'Error ',
          mb_ok + mb_iconerror);
        dmFemalog.fematrack2.Rollback;
        frDerechosUsr.Destroy;
        exit;
      end;

    end
    else
    begin
      // frDerechosusr.qrDerechosusr.CancelUpdates;
      dmFemalog.fematrack2.Rollback;
    end;
    frDerechosUsr.Destroy;
  end;
end;

procedure TfrUsrManager.dggruposDBTableView1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  case Key of

    8, 40, 38, 39, 37, 34, 33:
      cadbusca := '';
  end;
end;

procedure TfrUsrManager.dggruposDBTableView1KeyPress(Sender: TObject;
  var Key: Char);
begin
  if qrgrupos.Active = False then
    exit;
  case Key of
    #13:
      dgusuariosDBTableView1.OnDblClick(Sender);
    #27, #8, #40, #38, #39, #37, #34, #33:
      begin
        cadbusca := '';
        exit;
      end;
  else
    cadbusca := cadbusca + Char(Key);
    // Messagebox(handle,pchar(cadbusca),'erer',mb_ok);
    if cadbusca <> '' then
      qrgrupos.Locate('nombre', cadbusca, [loPartialKey, locaseinsensitive]);
  end;
end;

procedure TfrUsrManager.dgGruposEnter(Sender: TObject);
begin
  cadbusca := '';
  tipo := 1;
end;

procedure TfrUsrManager.dgGruposExit(Sender: TObject);
begin
  cadbusca := '';
end;

procedure TfrUsrManager.dgusuariosDBTableView1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  case Key of
    8, 40, 38, 39, 37, 34, 33:
      cadbusca := '';
  end;
end;

procedure TfrUsrManager.dgusuariosDBTableView1KeyPress(Sender: TObject;
  var Key: Char);
begin
  if qrusuarios.Active = False then
    exit;
  case Key of
    #13:
      dgusuariosDBTableView1.OnDblClick(Sender);
    #27, #8, #40, #38, #39, #37, #34, #33:
      begin
        cadbusca := '';
        exit;
      end;
  else
    cadbusca := cadbusca + Char(Key);
    // Messagebox(handle,pchar(cadbusca),'erer',mb_ok);
    if cadbusca <> '' then
      qrusuarios.Locate('login', cadbusca, [loPartialKey, locaseinsensitive]);
  end;
end;

procedure TfrUsrManager.dgUsuariosEnter(Sender: TObject);
begin
  cadbusca := '';
  tipo := 2;
end;

procedure TfrUsrManager.dgUsuariosExit(Sender: TObject);
begin
  cadbusca := '';
end;

procedure TfrUsrManager.dgUsuariosKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of

    8, 40, 38, 39, 37, 34, 33:
      cadbusca := '';
  end;
end;

procedure TfrUsrManager.ablasyCampos1Click(Sender: TObject);
var
  frTabCam: TfrTabCam;
  frtabcam2: Tfrtabcam2;
begin
  if tipo = 2 then
  begin
    Application.CreateForm(TfrTabCam, frTabCam);
    frTabCam.qrTablas.Active := False;
    frTabCam.qrTablas.ParamByName('user').AsInteger :=
      qrusuarios.fieldbyname('userid').AsInteger;
    frTabCam.qrTablas.Active := True;
    frTabCam.drData.Active := True;
    frTabCam.edNombre.Text := qrusuarios.fieldbyname('Login').AsString;
    dmFemalog.fematrack2.StartTransaction;
    if frTabCam.ShowModal = mrok then
    begin
      try
        dmFemalog.fematrack2.Commit;
      except
        dmFemalog.fematrack2.Rollback;
        Messagebox(Handle, 'Error al actualizar BD', 'Error ',
          mb_ok + mb_iconerror);
        frTabCam.Destroy;
        exit;
      end;
    end
    else
    begin
      dmFemalog.fematrack2.Rollback;
    end;
    frTabCam.Destroy;
  end;
  if tipo = 1 then
  begin
    Application.CreateForm(Tfrtabcam2, frtabcam2);
    frtabcam2.qrTablas.Active := False;
    frtabcam2.qrTablas.ParamByName('user').AsInteger :=
      qrgrupos.fieldbyname('grupoid').AsInteger;
    frtabcam2.qrTablas.Active := True;
    frtabcam2.drData.Active := True;
    frtabcam2.edNombre.Text := qrgrupos.fieldbyname('nombre').AsString;
    dmFemalog.fematrack2.StartTransaction;
    if frtabcam2.ShowModal = mrok then
    begin
      try
        dmFemalog.fematrack2.Commit;
      except
        dmFemalog.fematrack2.Rollback;
        Messagebox(Handle, 'Error al actualizar BD', 'Error ',
          mb_ok + mb_iconerror);
        frtabcam2.Destroy;
        exit;
      end;
    end
    else
    begin
      dmFemalog.fematrack2.Rollback;
    end;
    frtabcam2.Destroy;
  end;

end;

procedure TfrUsrManager.PropiedadesCampos1Click(Sender: TObject);
var
  frProp: TfrProp;
begin
  Application.CreateForm(TfrProp, frProp);
  dmFemalog.fematrack2.StartTransaction;
  if frProp.ShowModal = mrok then
  begin
    try
      dmFemalog.fematrack2.Commit;
    except
      dmFemalog.fematrack2.Rollback;
      Messagebox(Handle, 'Error al actualizar BD', 'Error ',
        mb_ok + mb_iconerror);
      frProp.Destroy;
      exit;
    end;
  end
  else
  begin
    dmFemalog.fematrack2.Rollback;
  end;
  frProp.Destroy;
end;

procedure TfrUsrManager.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Sesion.Parameters.ParamByName('@Session').value := dmFemalog.Derechos.Sesion;
  Sesion.Parameters.ParamByName('@userid').value := dmFemalog.Derechos.Usuario;
  Sesion.Parameters.ParamByName('@iphost').value := '';
  Sesion.Parameters.ParamByName('@host').value := '';
  Sesion.Parameters.ParamByName('@fechainicio').value := now;
  Sesion.Parameters.ParamByName('@fechafin').value := now;
  Sesion.Parameters.ParamByName('@todo').value := 2;
  Sesion.ExecProc;
end;

procedure TfrUsrManager.PublicaUpgrade1Click(Sender: TObject);
Var
  FS: TFileStream;
begin
  // zip.FileName:='femacarr.zip';
  FS := TFileStream.Create('femacarr.zip', fmOpenReadWrite or FmCreate);
  Try
    zip.CreateZip(FS);
  Finally
    FS.Free;
  End;
  zip.Open('femacarr.zip');
  // zip.SaveToStream(FS);
  zip.Active := True;
  zip.Entries.AddFile('femacarr.exe');
  zip.close;

  ftp.Connect;
  ftp.Put('femacarr.zip', 'femacarr.zip');
  ftp.Disconnect;

end;

end.
