unit DerechosUsr;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, dbcgrids, StdCtrls, DBCtrls, Buttons, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges, cxDBData,
  cxCheckBox, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, dxSkinsCore, dxSkinBasic,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxScrollbarAnnotations;

type
  TfrDerechosUsr = class(TForm)
    Label1: TLabel;
    EdLogin: TEdit;
    Label2: TLabel;
    EdGrupo: TEdit;
    dsgDerechos: TDataSource;
    dsDerechosusr: TDataSource;
    btnAceptar: TBitBtn;
    btnCancelar: TBitBtn;
    qrderechos: TFDQuery;
    qrderechosusr: TFDQuery;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1DBTableView1modulo: TcxGridDBColumn;
    cxGrid1DBTableView1grupoid: TcxGridDBColumn;
    cxGrid1DBTableView1moduloid: TcxGridDBColumn;
    cxGrid1DBTableView1Consulta: TcxGridDBColumn;
    cxGrid1DBTableView1Insercion: TcxGridDBColumn;
    cxGrid1DBTableView1Actualizacion: TcxGridDBColumn;
    cxGrid1DBTableView1Borrado: TcxGridDBColumn;
    cxGrid1DBTableView1Especial1: TcxGridDBColumn;
    cxGrid1DBTableView1Especial2: TcxGridDBColumn;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxGridDBTableView1moduloid: TcxGridDBColumn;
    cxGridDBTableView1userid: TcxGridDBColumn;
    cxGridDBTableView1modulo: TcxGridDBColumn;
    cxGridDBTableView1Consulta: TcxGridDBColumn;
    cxGridDBTableView1Insercion: TcxGridDBColumn;
    cxGridDBTableView1Actualizacion: TcxGridDBColumn;
    cxGridDBTableView1Borrado: TcxGridDBColumn;
    cxGridDBTableView1Especial1: TcxGridDBColumn;
    cxGridDBTableView1Especial2: TcxGridDBColumn;
    FDUpdateSQL1: TFDUpdateSQL;
    Label3: TLabel;
    Label4: TLabel;
    procedure btnAceptarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure cxGrid1DBTableView1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cxGrid1DBTableView1KeyPress(Sender: TObject; var Key: Char);
    procedure cxGrid1Enter(Sender: TObject);
    procedure cxGrid1Exit(Sender: TObject);
    procedure cxGridDBTableView1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cxGridDBTableView1KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
    cadbusca:string;
  end;


implementation

{$R *.dfm}

 uses modulodatos;

procedure TfrDerechosUsr.btnAceptarClick(Sender: TObject);
begin
  modalresult:=mrok;
  qrderechosusr.Prior;
  qrderechosusr.Next;
  qrderechos.Next;
  qrderechos.Prior;
end;

procedure TfrDerechosUsr.btnCancelarClick(Sender: TObject);
begin
 modalresult:=mrCancel;
end;

procedure TfrDerechosUsr.cxGrid1DBTableView1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  case Key  of
     8,40,38,39,37,34,33: CadBusca:='';
  end;
end;

procedure TfrDerechosUsr.cxGrid1DBTableView1KeyPress(Sender: TObject;
  var Key: Char);
begin
  if qrderechos.Active=false then
    exit;
   case Key  of
     #27,#8,#40,#38,#39,#37,#34,#33:
      begin
       CadBusca:='';
       exit;
      end;
   else
   CadBusca:=CadBusca+ char(Key);
  // Messagebox(handle,pchar(cadbusca),'erer',mb_ok);
   if cadbusca<>'' then
     qrderechos.Locate('modulo',cadBusca,[loPartialKey,locaseinsensitive]);
  end;
end;

procedure TfrDerechosUsr.cxGrid1Enter(Sender: TObject);
begin
 cadbusca:='';
end;

procedure TfrDerechosUsr.cxGrid1Exit(Sender: TObject);
begin
 cadbusca:='';
end;

procedure TfrDerechosUsr.cxGridDBTableView1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  case Key  of
     8,40,38,39,37,34,33: CadBusca:='';
  end;
end;

procedure TfrDerechosUsr.cxGridDBTableView1KeyPress(Sender: TObject;
  var Key: Char);
begin
   if qrderechosusr.Active=false then
    exit;
   case Key  of
     #27,#8,#40,#38,#39,#37,#34,#33:
      begin
       CadBusca:='';
       exit;
      end;
   else
   CadBusca:=CadBusca+ char(Key);
  // Messagebox(handle,pchar(cadbusca),'erer',mb_ok);
   if cadbusca<>'' then
     qrderechosusr.Locate('modulo',cadBusca,[loPartialKey,locaseinsensitive]);
  end;
end;

end.
