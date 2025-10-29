unit TabCamp;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,ModuloDatos, DB, Grids, DBGrids, Buttons, StdCtrls,
  dbcgrids, DBCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, cxDBData, cxCheckBox, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid;

type
  TfrTabCam = class(TForm)
    dsdata: TDataSource;
    btnAceptar: TBitBtn;
    btnCancelar: TBitBtn;
    Label5: TLabel;
    edNombre: TEdit;
    dsTablas: TDataSource;
    drdata: TFDQuery;
    qrtablas: TFDQuery;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1Tablaid: TcxGridDBColumn;
    cxGrid1DBTableView1Nombre: TcxGridDBColumn;
    cxGrid1DBTableView1Descripcion: TcxGridDBColumn;
    cxGrid1DBTableView1usuario: TcxGridDBColumn;
    cxGrid2DBTableView1: TcxGridDBTableView;
    cxGrid2Level1: TcxGridLevel;
    cxGrid2: TcxGrid;
    cxGrid2DBTableView1userid: TcxGridDBColumn;
    cxGrid2DBTableView1tabla: TcxGridDBColumn;
    cxGrid2DBTableView1campo: TcxGridDBColumn;
    cxGrid2DBTableView1Nombre: TcxGridDBColumn;
    cxGrid2DBTableView1insertar: TcxGridDBColumn;
    cxGrid2DBTableView1Modificar: TcxGridDBColumn;
    FDUpdateSQL1: TFDUpdateSQL;
    procedure FormShow(Sender: TObject);
    procedure DBGrid1Exit(Sender: TObject);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnAceptarClick(Sender: TObject);
    procedure qrTablasBeforeScroll(DataSet: TDataSet);
    procedure cxGrid1Exit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
     cadbusca:string;
  end;


implementation

{$R *.dfm}

 //uses modulodatos;


procedure TfrTabCam.btnCancelarClick(Sender: TObject);
begin
 modalresult:=mrcancel;
end;

procedure TfrTabCam.cxGrid1Exit(Sender: TObject);
begin
   cadbusca:='';
end;

procedure TfrTabCam.btnAceptarClick(Sender: TObject);
begin
 drdata.next;
 drdata.Prior;
 modalresult:=mrOk;
end;

procedure TfrTabCam.qrTablasBeforeScroll(DataSet: TDataSet);
begin
  drdata.ApplyUpdates;
end;

procedure TfrTabCam.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     case Key  of
     13,27,8,40,38,39,37,34,33: CadBusca:='';
  else
   CadBusca:=CadBusca+ char(Key);
     qrtablas.Locate('nombre',cadBusca,[loPartialKey,locaseinsensitive]);
  end;
end;

procedure TfrTabCam.DBGrid1Exit(Sender: TObject);
begin
  cadbusca:='';
end;

procedure TfrTabCam.FormShow(Sender: TObject);
begin
   cadbusca:='';
end;

end.
