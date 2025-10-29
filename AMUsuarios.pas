unit AMUsuarios;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ModuloDatos, DB, DBCtrls, EditNew, Edfm,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  ClonarDerechos;

type
  TfrMUsers = class(TForm)
    Label1: TLabel;
    edLogin: TEdit;
    Label2: TLabel;
    edNombre: TEdit;
    Label3: TLabel;
    edPassword: TEdit;
    Label4: TLabel;
    edRPassword: TEdit;
    Label5: TLabel;
    edDescrip: TEdit;
    btnGrupos: TBitBtn;
    btnAceptar: TBitBtn;
    btnCancelar: TBitBtn;
    btnHorario: TBitBtn;
    btnHosts: TBitBtn;
    btnCuenta: TBitBtn;
    chActiva: TCheckBox;
    chExpira: TCheckBox;
    // secure: TDCP_blowfish;
    Label6: TLabel;
    cbGrupo: TDBLookupComboBox;
    dsGrupos: TDataSource;
    cboficina: TDBLookupComboBox;
    Label7: TLabel;
    dsterminal: TDataSource;
    chfiltrof: TCheckBox;
    chkmaster: TCheckBox;
    edtpuesto: TEdfm;
    Label8: TLabel;
    Label9: TLabel;
    cbempresa: TDBLookupComboBox;
    dsempresa: TDataSource;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    edemail: TEdit;
    edempleado: TEdfm;
    edempleadot: TEdfm;
    qrgrupos: TFDQuery;
    qrempresa: TFDQuery;
    qroficinas: TFDQuery;
    qrusers: TFDQuery;
    edfvencep: TEdfm;
    Label13: TLabel;
    btnClonarDerechos: TButton;
    procedure FormShow(Sender: TObject);
    procedure btnAceptarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnClonarDerechosClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Modifica: boolean;
    userid: integer;
  end;

implementation

{$R *.dfm}

procedure TfrMUsers.FormShow(Sender: TObject);
begin
  DmFemalog.Fematrack2.StartTransaction;
  qroficinas.Active := true;
  btnClonarDerechos.Enabled := false;
  qrusers.Active := false;
  qrusers.parambyname('userid').AsInteger := userid;
  qrusers.Active := true;
  qrgrupos.Active := true;
  cboficina.KeyValue := 1;
  cbempresa.KeyValue := 1;
  qrempresa.Active := true;
  edtpuesto.Text := '3';
  // secure.Init('9856SDFEGH',80,NIL);
  if Modifica = true then
  begin
    btnClonarDerechos.Enabled := true;
    edLogin.Enabled := false;
    cbGrupo.KeyValue := qrusers.fieldbyname('grupoid').AsInteger;
    edLogin.Text := qrusers.fieldbyname('login').AsString;
    edNombre.Text := qrusers.fieldbyname('nombre').AsString;
    edDescrip.Text := qrusers.fieldbyname('descripcion').AsString;
    edPassword.Text := qrusers.fieldbyname('password').AsString;
    edRPassword.Text := qrusers.fieldbyname('password').AsString;
    edfvencep.Text := datetostr(qrusers.fieldbyname('fechavpassword')
      .AsDatetime);
    chActiva.Checked := qrusers.fieldbyname('activa').AsBoolean;
    chExpira.Checked := qrusers.fieldbyname('noExpira').AsBoolean;
    chfiltrof.Checked := qrusers.fieldbyname('filtroof').AsBoolean;
    chkmaster.Checked := qrusers.fieldbyname('blmaster').AsBoolean;
    edtpuesto.Text := qrusers.fieldbyname('tpuesto').AsString;
    cboficina.KeyValue := qrusers.fieldbyname('oficina').AsInteger;
    cbempresa.KeyValue := qrusers.fieldbyname('empresa').AsInteger;
    edemail.Text := qrusers.fieldbyname('email').AsString;
    edempleado.Text := qrusers.fieldbyname('empleado').AsString;
    edempleadot.Text := qrusers.fieldbyname('empleadot').AsString;
  end;

end;

procedure TfrMUsers.btnAceptarClick(Sender: TObject);
begin
  if cbGrupo.Text = '' then
  begin
    messagebox(handle, 'Seleccione el grupo de usuario', 'Error de Captura',
      mb_ok + mb_iconstop);
    cbGrupo.SetFocus;
    exit;
  end;
  if edLogin.Text = '' then
  begin
    messagebox(handle, 'Capture el Login de usuario', 'Error de Captura',
      mb_ok + mb_iconstop);
    edLogin.SetFocus;
    exit;
  end;
  if edPassword.Text = '' then
  begin
    messagebox(handle, 'Capture el password de usuario', 'Error de Captura',
      mb_ok + mb_iconstop);
    edPassword.SetFocus;
    exit;
  end;
  if edRPassword.Text = '' then
  begin
    messagebox(handle, 'Capture la confirmación del password de usuario',
      'Error de Captura', mb_ok + mb_iconstop);
    edRPassword.SetFocus;
    exit;
  end;
  if edfvencep.Text = '' then
  begin
    messagebox(handle, 'Capture la fecha de vencimiento', 'Error',
      mb_ok + mb_iconstop);
    edfvencep.SetFocus;
    exit;
  end;
  if edtpuesto.Text = '' then
  begin
    messagebox(handle, 'Capture el tipo de puesto', 'Error de Captura',
      mb_ok + mb_iconstop);
    edtpuesto.SetFocus;
    exit;
  end;
  if cbempresa.KeyValue = 0 then
  begin
    messagebox(handle, 'Seleccione la empresa', 'Error de Captura',
      mb_ok + mb_iconstop);
    cbempresa.SetFocus;
    exit;
  end;
  if cboficina.KeyValue = 0 then
  begin
    messagebox(handle, 'Seleccione la oficina', 'Error de Captura',
      mb_ok + mb_iconstop);
    cboficina.SetFocus;
    exit;
  end;

  if Modifica = false then
  begin
    if qrusers.Locate('login', edLogin.Text, []) then
    begin
      messagebox(handle, 'Login de usuario ya existe, capture otro distinto',
        'Error de Captura', mb_ok + mb_iconstop);
      edLogin.SetFocus;
      exit;
    end;
    qrusers.Insert;
  end
  else
  begin
    qrusers.Edit;
  end;
  // secure.Init('9856SDFEGH',80,NIL);
  // secure.Reset;
  qrusers.fieldbyname('login').AsString := edLogin.Text;
  qrusers.fieldbyname('grupoid').AsInteger := cbGrupo.KeyValue;
  qrusers.fieldbyname('nombre').AsString := edNombre.Text;
  qrusers.fieldbyname('descripcion').AsString := edDescrip.Text;
  qrusers.fieldbyname('password').AsString := trim(edPassword.Text);
  qrusers.fieldbyname('FechavPassword').AsDatetime := strtodate(edfvencep.Text);
  qrusers.fieldbyname('activa').AsBoolean := chActiva.Checked;
  qrusers.fieldbyname('noexpira').AsBoolean := chExpira.Checked;
  qrusers.fieldbyname('filtroof').AsBoolean := chfiltrof.Checked;
  qrusers.fieldbyname('blmaster').AsBoolean := chkmaster.Checked;
  qrusers.fieldbyname('tpuesto').AsInteger := strtoint(edtpuesto.Text);
  qrusers.fieldbyname('oficina').AsInteger := cboficina.KeyValue;
  qrusers.fieldbyname('empresa').AsInteger := cbempresa.KeyValue;
  qrusers.fieldbyname('empleado').AsInteger := edempleado.ValueInteger;
  qrusers.fieldbyname('empleadot').AsInteger := edempleadot.ValueInteger;
  qrusers.fieldbyname('email').AsString := edemail.Text;
  qrusers.fieldbyname('tipo').AsString := 'U';
  try
    qrusers.Post;
    // qrusers.CommitUpdates;
    DmFemalog.Fematrack2.Commit;
  except
    DmFemalog.Fematrack2.Rollback;
    messagebox(handle, 'Error al grabar', 'Error de BD', mb_ok + mb_iconstop);
    qrusers.Cancel;

  end;
  modalresult := mrok;
end;

procedure TfrMUsers.btnCancelarClick(Sender: TObject);
begin
  DmFemalog.Fematrack2.Rollback;
  modalresult := mrcancel;
end;

procedure TfrMUsers.btnClonarDerechosClick(Sender: TObject);
var
  frClonarDerechos: TfrClonarDerechos;
begin
  Application.CreateForm(TfrClonarDerechos, frClonarDerechos);
  frClonarDerechos.userid := userid;
  frClonarDerechos.ShowModal;
  frClonarDerechos.Destroy;

end;

end.
