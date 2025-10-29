unit Modulos;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, EditAlign, DBCtrls, DB, Grids,
  DBGrids, Buttons,ModuloDatos,buscar1, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TfrModulos = class(TForm)
    Label1: TLabel;
    edNombre: TEdit;
    Label2: TLabel;
    edDescrip: TEdit;
    Label3: TLabel;
    cbTipoModulo: TDBLookupComboBox;
    dstipomod: TDataSource;
    dsModulos: TDataSource;
    dgModulos: TDBGrid;
    btnAgregar: TBitBtn;
    btnEditar: TBitBtn;
    btnGrabar: TBitBtn;
    btnBuscar: TBitBtn;
    btnBorrar: TBitBtn;
    btnSalir: TBitBtn;
    btnCancelar: TBitBtn;
    chbitacora: TCheckBox;
    qrtipomod: TFDQuery;
    qrmodulos: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure qrModulosAfterScroll(DataSet: TDataSet);
    procedure qrTipoModAfterOpen(DataSet: TDataSet);
    procedure btnAgregarClick(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure btnGrabarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnBorrarClick(Sender: TObject);
    procedure btnSalirClick(Sender: TObject);
    procedure btnBuscarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Edicion:boolean;
    procedure Botones(status:integer);

  end;



implementation

{$R *.dfm}

procedure TfrModulos.FormShow(Sender: TObject);
begin
  qrModulos.Active:=True;
  qrtipoMod.Active:=True;
end;

procedure TfrModulos.Botones(status:integer);
begin
case status of
    1:begin  // Activa sin registros
       btnagregar.Enabled:=True;
       btneditar.Enabled:=False;
       btngrabar.Enabled:=False;
       btnCancelar.Enabled:=False;
       btnbuscar.Enabled:=False;
       btnBorrar.Enabled:=False;
       btnSalir.Enabled:=True;
      end;
    2:begin // activa con registros
       btnagregar.Enabled:=True;
       btneditar.Enabled:=True;
       btngrabar.Enabled:=False;
       btnCancelar.Enabled:=False;
       btnbuscar.Enabled:=True;
       btnBorrar.Enabled:=True;
       btnSalir.Enabled:=True;
      end;
    3:begin  // agregar editar btn
       btnagregar.Enabled:=False;
       btneditar.Enabled:=False;
       btngrabar.Enabled:=True;
       btnCancelar.Enabled:=True;
       btnbuscar.Enabled:=False;
       btnBorrar.Enabled:=False;
       btnSalir.Enabled:=False;
      end;
  end;
end;
procedure TfrModulos.qrModulosAfterScroll(DataSet: TDataSet);
begin
  if btnGrabar.Enabled=True then
    exit;
  if (qrmodulos['moduloid']<>null) then
   begin
     ednombre.Text:=qrmodulos.fieldbyname('nombre').AsString;
     edDescrip.Text:=qrmodulos.fieldbyname('descripcion').AsString;
     cbtipomodulo.KeyValue:=qrmodulos.fieldbyname('tipomod').Asinteger;
     chbitacora.Checked:=qrmodulos.fieldbyname('bitacora').AsBoolean;
   end
  else
   begin
     ednombre.Text:='';
     edDescrip.Text:='';
     cbtipomodulo.KeyValue:=0;
     chbitacora.Enabled:=False;
   end;
end;

procedure TfrModulos.qrTipoModAfterOpen(DataSet: TDataSet);
begin
  if qrmodulos['moduloid']=null then
    botones(1)
  else
    botones(2);
  qrmodulos.AfterScroll(qrmodulos);
end;

procedure TfrModulos.btnAgregarClick(Sender: TObject);
begin
   botones(3);
   ednombre.Enabled:=True;
   eddescrip.Enabled:=True;
   cbtipomodulo.Enabled:=True;
   ednombre.Text:='';
   edDescrip.Text:='';
   cbtipomodulo.KeyValue:=0;
   chbitacora.Enabled:=True;
   chbitacora.Checked:=False;
   ednombre.SetFocus;
   dgmodulos.Enabled:=False;
   edicion:=False;
end;

procedure TfrModulos.btnEditarClick(Sender: TObject);
begin
   botones(3);
   eddescrip.Enabled:=True;
   cbtipomodulo.Enabled:=True;
   eddescrip.SetFocus;
   chbitacora.Enabled:=True;
   dgmodulos.Enabled:=False;
   edicion:=True;
end;

procedure TfrModulos.btnGrabarClick(Sender: TObject);
begin
  if ednombre.Text='' then
   begin
     Messagebox(handle,'Capture el nombre del modulo','Error de captura',mb_ok+mb_iconerror);
     ednombre.SetFocus;
     exit;
   end;
  if cbtipomodulo.Text='' then
    begin
     Messagebox(handle,'Seleccione el tipo de modulo','Error de captura',mb_ok+mb_iconerror);
     cbtipomodulo.SetFocus;
     exit;
   end;
   DmFemaLog.Fematrack2.StartTransaction;
   if edicion then
    qrmodulos.Edit
   else
    qrmodulos.Insert;

   qrmodulos.FieldByName('nombre').AsString:=ednombre.Text;
   qrmodulos.FieldByName('descripcion').AsString:=eddescrip.Text;
   qrmodulos.FieldByName('tipomod').AsInteger:=Cbtipomodulo.KeyValue;
   qrmodulos.fieldbyname('bitacora').AsBoolean:=chbitacora.Checked;
   try
     qrmodulos.Post;
    // qrModulos.CommitUpdates;
     dmFemalog.Fematrack2.Commit;
   except
     Messagebox(Handle,'Regitro no se grabo','Error db',mb_ok+mb_iconstop);
     qrmodulos.Cancel;
     dmfemalog.Fematrack2.Rollback;
     exit;
   end;
  qrmodulos.Active:=False;
  qrmodulos.Active:=True;
  botones(2);
  ednombre.Enabled:=false;
  eddescrip.Enabled:=False;
  cbtipomodulo.Enabled:=False;
  chbitacora.Enabled:=False;
  dgmodulos.Enabled:=True;
  btnagregar.Enabled:=true;
end;

procedure TfrModulos.btnCancelarClick(Sender: TObject);
begin
 if qrmodulos['moduloid']=null then
    botones(1)
  else
    botones(2);
  ednombre.Enabled:=false;
  eddescrip.Enabled:=False;
  cbtipomodulo.Enabled:=False;
  chbitacora.Enabled:=False;
  dgmodulos.Enabled:=True;
  btnagregar.Enabled:=true;
  qrmodulos.AfterScroll(qrmodulos);
end;

procedure TfrModulos.btnBorrarClick(Sender: TObject);
begin
 if Messagebox(handle,'Estas seguro de borrar registro S/N?','Confirma de borrado',mb_yesno+mb_iconquestion)=idyes then
  begin
    try
      dmFemalog.Fematrack2.StartTransaction;
      qrmodulos.Delete;
      dmFemalog.Fematrack2.Commit;
    except
      MessageBox(Handle,'Registro no borrado tabla con referencias','Borrar',mb_ok+mb_iconstop);
      dmFemalog.Fematrack2.Rollback;
      exit;
    end;
   if qrmodulos['moduloid']=null then
    botones(1)
  else
    botones(2);
  qrmodulos.AfterScroll(qrmodulos);
  end;
end;

procedure TfrModulos.btnSalirClick(Sender: TObject);
begin
  modalresult:=mrok;
end;

procedure TfrModulos.btnBuscarClick(Sender: TObject);
var
  frBuscar1: TfrBuscar1;
  Marca:TBookMark;
begin
  Application.CreateForm(TfrBuscar1, frBuscar1);
  frBuscar1.Campo:='nombre';
  frBuscar1.tipo:=2;
  frBuscar1.lbDescribe.Caption:='Nombre';
  frBuscar1.dsBuscar.DataSet:=qrModulos;
  marca:=qrmodulos.GetBookmark;
  frBuscar1.SinTexto:='Capture el nombre del modulo a buscar';
  if frBuscar1.ShowModal=mrcancel then
    qrmodulos.GotoBookmark(marca);
  qrmodulos.FreeBookmark(marca);
  frBuscar1.Destroy;
end;

end.
