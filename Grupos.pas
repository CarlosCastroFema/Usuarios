unit Grupos;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Mask, DBCtrls;

type
  TfrMGrupos = class(TForm)
    Label1: TLabel;
    edNombre: TEdit;
    Label2: TLabel;
    edDescrip: TEdit;
    btnAceptar: TBitBtn;
    btnCancelar: TBitBtn;
    chActivo: TCheckBox;
    procedure btnAceptarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Modifica:Boolean;
    Grupoid:integer;
  end;

var
  frMGrupos: TfrMGrupos;

implementation

{$R *.dfm}

procedure TfrMGrupos.btnAceptarClick(Sender: TObject);
begin
 if ednombre.Text='' then
  begin
     messagebox(handle,'Capture el Nombre del Grupo','Error de Captura',mb_ok+mb_iconstop);
     ednombre.SetFocus;
     exit;
   end;
  modalresult:=mrok;
end;

procedure TfrMGrupos.btnCancelarClick(Sender: TObject);
begin

  modalresult:=mrcancel;
end;

procedure TfrMGrupos.FormShow(Sender: TObject);
begin
 if modifica then
   ednombre.Enabled:=False;
end;

end.
