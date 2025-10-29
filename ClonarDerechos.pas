unit ClonarDerechos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, dxSkinsCore, dxSkinBasic, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide,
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
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, Vcl.StdCtrls, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, Data.Win.ADODB;

type
  TfrClonarDerechos = class(TForm)
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    txtNombre: TEdit;
    Label1: TLabel;
    btnClonar: TButton;
    cxGrid1DBTableView1IDUsuario: TcxGridDBColumn;
    cxGrid1DBTableView1Login: TcxGridDBColumn;
    cxGrid1DBTableView1NombreUsuario: TcxGridDBColumn;
    cxGrid1DBTableView1Grupo: TcxGridDBColumn;
    cxGrid1DBTableView1Descripcion: TcxGridDBColumn;
    dsUsuarios: TDataSource;
    qrUsuarios: TFDQuery;
    spClonarDerechos: TADOStoredProc;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxGrid1DBTableView1FocusedRecordChanged
      (Sender: TcxCustomGridTableView;
      APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnClonarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    userid: integer;
    useridClonar: integer;
  end;

var
  frClonarDerechos: TfrClonarDerechos;

implementation

{$R *.dfm}

procedure TfrClonarDerechos.btnClonarClick(Sender: TObject);
begin
  if (userid > 0) and (useridClonar > 0) then
  begin

    begin
      try
        spClonarDerechos.Close;
        spClonarDerechos.Parameters.ParamByName('@userNuevo').Value := userid;
        spClonarDerechos.Parameters.ParamByName('@userCopiar').Value :=
          useridClonar;
        spClonarDerechos.ExecProc;
        ShowMessage('Se Actualizo con exito los permisos');
      Except
        on E: Exception do
          ShowMessage('Error al copiar los permisos ' + E.Message);

      end;

    end;
  end;
end;

procedure TfrClonarDerechos.cxGrid1DBTableView1FocusedRecordChanged
  (Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord
  : TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
var
  Nombre: String;
begin
  if Assigned(AFocusedRecord) then
  begin
    Nombre := VarToStr(AFocusedRecord.Values
      [cxGrid1DBTableView1.GetColumnByFieldName('Nombre').Index]);
    txtNombre.Text := Nombre;
    useridClonar :=
      VarToStr(AFocusedRecord.Values[cxGrid1DBTableView1.GetColumnByFieldName
      ('UserID').Index]).ToInt64;
  end;

end;

procedure TfrClonarDerechos.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  qrUsuarios.Active := false;
end;

procedure TfrClonarDerechos.FormCreate(Sender: TObject);
begin
cxGrid1DBTableView1.ApplyBestFit();
end;

procedure TfrClonarDerechos.FormShow(Sender: TObject);
begin
  qrUsuarios.Active := true;
end;

end.
