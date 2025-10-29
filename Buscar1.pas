unit Buscar1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, Buttons;

type
  TfrBuscar1 = class(TForm)
    dsBuscar: TDataSource;
    lbDescribe: TLabel;
    edBusca: TEdit;
    btnBuscar: TBitBtn;
    btnSalir: TBitBtn;
    procedure btnBuscarClick(Sender: TObject);
    procedure btnSalirClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Campo:string;
    SinTexto:string;
    tipo:integer;
    
  end;


implementation

{$R *.dfm}



procedure TfrBuscar1.btnBuscarClick(Sender: TObject);
var
 encontrado:boolean;
begin
  if edbusca.Text='' then
   begin
     Messagebox(Handle,pchar(sintexto),'Error de captura',mb_ok+mb_iconerror);
     edbusca.SetFocus;
     exit;
   end;
  Encontrado:=False; 
  case tipo of
    1:encontrado:=dsbuscar.DataSet.Locate(campo,strtoint(edbusca.Text),[]);
    2:encontrado:=dsbuscar.DataSet.Locate(campo,edbusca.Text,[loCaseInsensitive]);
  end;

  if Encontrado then
    modalresult:=mrok
  else
   if Messagebox(Handle,'Registro no encontrado buscar otra vez, S/N?','Buscar',mb_yesno+mb_iconquestion)=idyes then
    begin
      edbusca.SetFocus;
      exit;
    end
   else
     modalresult:=mrcancel;

end;

procedure TfrBuscar1.btnSalirClick(Sender: TObject);
begin
  modalresult:=mrcancel;
end;

end.