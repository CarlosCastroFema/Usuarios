unit Propcampos;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, dbcgrids, StdCtrls, Mask, DBCtrls, DB, Grids, DBGrids,
  Buttons, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrProp = class(TForm)
    DBCtrlGrid1: TDBCtrlGrid;
    DBGrid1: TDBGrid;
    dsTablas: TDataSource;
    dsCAmpos: TDataSource;
    DBText1: TDBText;
    DBText2: TDBText;
    DBCheckBox1: TDBCheckBox;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBCheckBox2: TDBCheckBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    btnAceptar: TBitBtn;
    btnCancelar: TBitBtn;
    qrtablas: TFDQuery;
    qrcampos: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure DBGrid1Exit(Sender: TObject);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnAceptarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    cadbusca:string;
  end;


implementation

{$R *.dfm}

procedure TfrProp.btnCancelarClick(Sender: TObject);
begin
 modalresult:=mrcancel;
end;

procedure TfrProp.btnAceptarClick(Sender: TObject);
begin
  qrcampos.Next;
  qrcampos.Prior;
  modalresult:=mrok;
end;

procedure TfrProp.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
    case Key  of
     13,27,8,40,38,39,37,34,33: CadBusca:='';
  else
   CadBusca:=CadBusca+ char(Key);
     qrtablas.Locate('nombre',cadBusca,[loPartialKey,locaseinsensitive]);
  end;
end;

procedure TfrProp.DBGrid1Exit(Sender: TObject);
begin
 cadbusca:='';
end;

procedure TfrProp.FormShow(Sender: TObject);
begin
 qrtablas.Active:=True;
 qrcampos.Active:=True;
  cadbusca:='';
end;

end.
