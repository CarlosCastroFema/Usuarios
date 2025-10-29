unit tabcam2;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, StdCtrls, DBCtrls, DBCGrids, Buttons, DB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, cxDBData, cxCheckBox, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid;

type
  Tfrtabcam2 = class(TForm)
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    btnAceptar: TBitBtn;
    btnCancelar: TBitBtn;
    edNombre: TEdit;
    dsdata: TDataSource;
    dsTablas: TDataSource;
    qrtablas: TFDQuery;
    drdata: TFDQuery;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1Tablaid: TcxGridDBColumn;
    cxGrid1DBTableView1Nombre: TcxGridDBColumn;
    cxGrid1DBTableView1Descripcion: TcxGridDBColumn;
    cxGrid1DBTableView1usuario: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    cxGrid2: TcxGrid;
    cxGrid2DBTableView1: TcxGridDBTableView;
    cxGrid2DBTableView1userid: TcxGridDBColumn;
    cxGrid2DBTableView1tabla: TcxGridDBColumn;
    cxGrid2DBTableView1campo: TcxGridDBColumn;
    cxGrid2DBTableView1Nombre: TcxGridDBColumn;
    cxGrid2DBTableView1insertar: TcxGridDBColumn;
    cxGrid2DBTableView1Modificar: TcxGridDBColumn;
    cxGrid2Level1: TcxGridLevel;
    FDUpdateSQL1: TFDUpdateSQL;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnAceptarClick(Sender: TObject);
    procedure qrTablasBeforeScroll(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure DBGrid1Exit(Sender: TObject);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    cadbusca:string;
  end;



implementation

{$R *.dfm}

procedure Tfrtabcam2.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   case Key  of
     13,27,8,40,38,39,37,34,33: begin
                             CadBusca:='';
                              exit;
                              end;
  else
   CadBusca:=CadBusca+ char(Key);
     qrtablas.Locate('nombre',cadBusca,[loPartialKey,locaseinsensitive]);
  end;
end;

procedure Tfrtabcam2.DBGrid1Exit(Sender: TObject);
begin
   cadbusca:='';
end;

procedure Tfrtabcam2.FormShow(Sender: TObject);
begin
   cadbusca:='';
end;

procedure Tfrtabcam2.qrTablasBeforeScroll(DataSet: TDataSet);
begin
   drdata.ApplyUpdates;
end;

procedure Tfrtabcam2.btnAceptarClick(Sender: TObject);
begin
   drdata.Next;
   drdata.Prior;
   modalresult:=mrOk;
end;

procedure Tfrtabcam2.btnCancelarClick(Sender: TObject);
begin
modalresult:=mrcancel;
end;

end.
