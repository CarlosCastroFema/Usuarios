unit ModuloDatos;

interface

uses
  SysUtils, Classes, DB,  usrDerechos, controls,
  stdctrls, ADODB, comobj, ShlObj, Winsock,cxGrid,cxGridExportLink, Dialogs,
  QExport4, QExport4XLS, QExport4Xlsx, soap.encddecd, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys,
  FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait,
  FireDAC.Comp.Client,Forms,Editnew;



type
  TDmFemalog = class(TDataModule)
    fematrack: TADOConnection;
    spfechahora: TADOStoredProc;
    qrtime: TADOQuery;
    CertaTrack: TADOConnection;
    Advantage: TADOConnection;
    Savexls: TSaveDialog;
    qrexport: TQExport4Xlsx;
    Maximo: TADOConnection;
    femalog: TADOConnection;
    ADOConnection1x: TADOConnection;
    Fematrack2: TFDConnection;
    Femacarr: TADOConnection;
    procedure dtFemalog2AfterDisconnect(Sender: TObject);
    procedure fematrackAfterDisconnect(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
    //index: Largeint;
    conecta: boolean;
    Derechos: TDerechos;
    // index : TGuid;
    constructor Create(AOwner: TComponent); override;
    function NumLetra(const mNum: Currency;
      const iIdioma, Moneda: Smallint): String;
    function GetOficina: integer;
    function GetRecolecta: boolean;
    function GetPrevalida: boolean;
    function GetOfOriginal: integer;
    function GetEmOriginal: integer;
    function GetOficina2: string;
    function GetUsuario: integer;
    function GetEmpresa: integer;
    function GetGrupo: integer;
    function GetPuesto: integer;
   // function index:Largeint;
    procedure StartTran;
    procedure RollTran;
    procedure CommTran;
    procedure StartTran2;
    procedure RollTran2;
    procedure CommTran2;
    function fcompara(const fecha1, fecha2: tdatetime): integer;
    function formatofecha(const formato: integer; fecha: tdatetime): string;
    function getdate: tdatetime;
  //  function exportab(tab: Ttable; SFile: string): boolean; overload;
    function exportab(tab: Tadotable; SFile: string): boolean; overload;
    function exportab(tab: TADOQuery; SFile: string): boolean; overload;
    function exporta(tab: Tadotable; SFile: string): boolean;
    function PathToMyDocuments: string;
    function GetTempDirectory: String;
    function MyGetTempFile(const APrefix: string): string;
    function ValidEmail(email: string): boolean;
    function ValidEmail2(email: string): boolean;
    function AddToken(const aToken, S: String; Separator: Char;
      StringLimit: integer): String;
    procedure Split(const S: String; Separator: Char;
      MyStringList: TStringList);
    function GetNextToken(Const S: string; Separator: Char;
      var StartPos: integer): String;
    function getIPs: Tstrings;
    procedure addParametro(var Query: TADOQuery; Nombre: string;
      dType: TDataType; Direc: TParameterDirection; valor: variant);
    procedure Alerta(const mensaje:string); overload;
    procedure Alerta(const mensaje1,mensaje2:string); overload;
    procedure Alerta(const mensaje1,mensaje2,mensaje3:string); overload;
    function CapturaDato(const nombre,nocap:string; var dato:string):integer;
    function CapturaDato2(const nombre,nocap:string;var dato:string):integer;
    function CapturaDato3(const nombre1,nombre,nocap1,nocap:string; var dato1,dato:string):integer;
    function CapturaDato4(const nombre1,nombre,nocap1,nocap:string; var dato1,dato:string):integer;
    function CapturaDato5(const nombre,nocap:string;var dato:integer):integer;
    function CapturaFechaHora(const nombre1,nombre,nocap1,nocap:string; var dato:Tdatetime):integer;
    function CapturaFecha(const nombre,nocap:string; var dato:Tdatetime):integer;
    function Observaciones(var observa:string):integer;
    function Rangofechas(var fechaini,fechafin:tdatetime;caption:string):boolean;
    procedure ExcelSave(agrid:TcxGrid;hdw:Cardinal);
    function BuscarPalabra(const archivo:TStringlist;const segmento:string):boolean;
    function MesNombre(const mes:integer):string;
    function operador_bloqueado(const operador, origen, destino, tipo:integer):boolean;
    procedure DecodeBaseToFile(const FileName: string; const EncodedString: AnsiString);
    function EncodeFile(const FileName: string): AnsiString;
    procedure GetSubDirectories(const directory : string; var list : TStringList; Attr: Integer) ;
    // function ChecaCampoValor(const valact:variant;const valcomp:variant)
    Procedure GetFileList(aFiles : TStringList; sPath : string; sMask : string = '*.*'; bFullPath : Boolean = False);
    procedure decodeEDI(const archivo:TStringlist;const segmento:string;const posicion:integer; var valor:string;const element,segment:char);
    procedure decodeEDI3(const archivo:TStringlist;const segmento:string;const posicion, cantidad:integer; var valor:string);
    procedure decodeEDI2(const archivo:TStringlist;const segmento,segid:string;const posicion,posid:integer;var valor:string);
    procedure decodeEDI4(const archivo:TStringlist;const segmento,segid:string;const posicion,cantidad,posid:integer;var valor:string);
    procedure decodeEDI5(const archivo:TStringlist;const segmento,segid:string;const posicion,cantidad,posid:integer;var valor:string);
    procedure decodeEDI6(const archivo:TStringlist;const segmento:string;const posicion, cantidad:integer; var valor:string);

  end;

type
  arreglo = array [0 .. 20] of integer;

type
  arreglo2 = array [0 .. 20] of string;



type
  Tcorreos = class(TObject)
    body, recipe: Tstrings;
    subject: string;
    para: string;
  public
    constructor Create(owner: TObject);
    destructor Destroy; override;
    procedure inicia;
  end;

var
  DmFemalog: TDmFemalog;
  Aplicacion:integer;



const
  Insercion = 1;
  Actualizacion = 2;
  Borrado = 3;
  Consulta = 4;
  Bitacora = 5;
  Especial1 = 6;
  Especial2 = 7;
  MAX_PATH= 200;

implementation

uses alertam,capdato,rangofechas,operaban,RegularExpressions;

{$R *.dfm}


procedure TDmFemalog.decodeEDI2(const archivo:TStringlist;const segmento, segid:string;const posicion,posid:integer; var valor:string);
var
 x,x1,x2,I:integer;
 cad, cad2,segbusca:string;
begin
  x1:=0;
  x:=0;
  segbusca:='';
  valor:='';
  for I := 0 to archivo.Count - 1 do
   if copy(archivo.Strings[i],0,length(trim(segmento)))=trim(segmento) then
    begin
      x1:=0;
      x:=0;
      cad:='';
      cad2:='';
      segbusca:=archivo.Strings[i];
      while (x1<=posicion) and (length(trim(segbusca))>x) do
       begin
        if segbusca[x]='*' then
         x1:=x1+1;
         if (x1=posicion) and ((segbusca[x+1]<>'*') and (segbusca[x+1]<>'~')) then
           cad:=cad+segbusca[x+1];
        x:=x+1;
      end;
      if cad<>'' then
       begin
         x:=0;
         x1:=0;
         while (x1<=posid) and (length(trim(segbusca))>x) do
          begin
           if segbusca[x]='*' then
             x1:=x1+1;
             if (x1=posid) and ((segbusca[x+1]<>'*') and (segbusca[x+1]<>'~')) then
             cad2:=cad2+segbusca[x+1];
            x:=x+1;
         end;
         if cad2=segid then
          valor:=cad;
       end;
    end;
end;

procedure TDmFemalog.decodeEDI5(const archivo:TStringlist;const segmento, segid:string;const posicion,cantidad,posid:integer; var valor:string);
var
 x,x1,x2,I,numero:integer;
 cad, cad2,segbusca:string;
begin
  x1:=0;
  x:=0;
  segbusca:='';
  valor:='';
  numero:=0;
  for I := 0 to archivo.Count - 1 do
   if copy(archivo.Strings[i],0,length(trim(segmento)))=trim(segmento) then
     begin
         x:=0;
         x1:=0;
         cad2:='';
         segbusca:=archivo.Strings[i];
         while (x1<=posid) and (length(trim(segbusca))>x) do
          begin
           if segbusca[x]='*' then
             x1:=x1+1;
             if (x1=posid) and ((segbusca[x+1]<>'*') and (segbusca[x+1]<>'~')) then
             cad2:=cad2+segbusca[x+1];
            x:=x+1;
         end;

      if cad2=segid then
      begin
       if numero=cantidad-1 then
        begin
        x1:=0;
        x:=0;
        cad:='';
        cad2:='';
        while (length(trim(segbusca))>=x) do
         begin
           if segbusca[x]='*' then
             x1:=x1+1;
           if (x1>=posicion)  then  // and ((segbusca[x+1]<>'*') and (segbusca[x+1]<>'~'))
           cad:=cad+segbusca[x+1];
          x:=x+1;
         end;
          valor:=cad;
          break;
        end;
        numero:=numero+1
      end;
     end;

end;

procedure TDmFemalog.decodeEDI6(const archivo:TStringlist;const segmento:string;const posicion, cantidad:integer; var valor:string);
var
 x,x1,x2,I, numero:integer;
 cad,segbusca:string;
begin
  x1:=0;
  x:=0;
  numero:=0;
  segbusca:='';
  for I := 0 to archivo.Count - 1 do
   begin
   if copy(archivo.Strings[i],0,length(trim(segmento)))=trim(segmento) then
    if numero=cantidad-1 then
     begin
      segbusca:=archivo.Strings[i];
      break;
    end
   else
     numero:=numero+1;
   end;
 if segbusca<>'' then
  begin
  while (length(trim(segbusca))>=x) do
  begin
     if (segbusca[x]='*')  then
       x1:=x1+1;
     if (x1>=posicion) then // and ((segbusca[x+1]<>'*') and (segbusca[x+1]<>'~')) then
       cad:=cad+segbusca[x+1];
    x:=x+1;
  end;
   valor:=cad;
  end
 else
   valor:='';
end;


procedure TDmFemalog.decodeEDI4(const archivo:TStringlist;const segmento, segid:string;const posicion,cantidad,posid:integer; var valor:string);
var
 x,x1,x2,I,numero:integer;
 cad, cad2,segbusca:string;
begin
  x1:=0;
  x:=0;
  segbusca:='';
  valor:='';
  numero:=0;
  for I := 0 to archivo.Count - 1 do
   if copy(archivo.Strings[i],0,length(trim(segmento)))=trim(segmento) then
     begin
         x:=0;
         x1:=0;
         cad2:='';
         segbusca:=archivo.Strings[i];
         while (x1<=posid) and (length(trim(segbusca))>x) do
          begin
           if segbusca[x]='*' then
             x1:=x1+1;
             if (x1=posid) and ((segbusca[x+1]<>'*') and (segbusca[x+1]<>'~')) then
             cad2:=cad2+segbusca[x+1];
            x:=x+1;
         end;

      if cad2=segid then
      begin
       if numero=cantidad-1 then
        begin
        x1:=0;
        x:=0;
        cad:='';
        cad2:='';
        while (x1<=posicion) and (length(trim(segbusca))>x) do
         begin
          if segbusca[x]='*' then
           x1:=x1+1;
           if (x1=posicion) and ((segbusca[x+1]<>'*') and (segbusca[x+1]<>'~')) then
           cad:=cad+segbusca[x+1];
          x:=x+1;
         end;
          valor:=cad;
          break;
        end;
        numero:=numero+1
      end;
     end;

end;

procedure TDmFemalog.decodeEDI(const archivo:TStringlist;const segmento:string;const posicion:integer; var valor:string;const element,segment:char);
var
 x,x1,x2,I:integer;
 cad,segbusca:string;
begin
  x1:=0;
  x:=0;
  segbusca:='';
  for I := 0 to archivo.Count - 1 do
   if copy(archivo.Strings[i],0,length(trim(segmento)))=trim(segmento) then
    begin
      segbusca:=archivo.Strings[i];
      //if segmento='NTE' then
       // archivo.Strings[i]:='';
      break;
    end;
 if segbusca<>'' then
  begin
  while (x1<=posicion) and (length(trim(segbusca))>x) do
  begin
     if (segbusca[x]=element)  then
       x1:=x1+1;
     if (x1=posicion) and ((segbusca[x+1]<>element) and (segbusca[x+1]<>segment))  then
       cad:=cad+segbusca[x+1];
    x:=x+1;
  end;
   valor:=cad;
  end
 else
   valor:='';
end;

procedure TDmFemalog.decodeEDI3(const archivo:TStringlist;const segmento:string;const posicion, cantidad:integer; var valor:string);
var
 x,x1,x2,I, numero:integer;
 cad,segbusca:string;
begin
  x1:=0;
  x:=0;
  numero:=0;
  segbusca:='';
  for I := 0 to archivo.Count - 1 do
   begin
   if copy(archivo.Strings[i],0,length(trim(segmento)))=trim(segmento) then
    if numero=cantidad-1 then
     begin
      segbusca:=archivo.Strings[i];
      break;
    end
   else
     numero:=numero+1;
   end;
 if segbusca<>'' then
  begin
  while (x1<=posicion) and (length(trim(segbusca))>x) do
  begin
     if (segbusca[x]='*')  then
       x1:=x1+1;
     if (x1=posicion) and ((segbusca[x+1]<>'*') and (segbusca[x+1]<>'~')) then
       cad:=cad+segbusca[x+1];
    x:=x+1;
  end;
   valor:=cad;
  end
 else
   valor:='';
end;


Procedure TDmFemalog.GetFileList(aFiles : TStringList; sPath : string; sMask : string = '*.*'; bFullPath : Boolean = False);
var
iIndex : Integer;
SearchRec : TSearchRec;
begin
if aFiles = Nil then
aFiles := TStringList.Create;

if sPath[Length(sPath)] <> '\' then
sPath := sPath + '\';

iIndex := FindFirst(sPath+sMask, faArchive, SearchRec);

while iIndex = 0 do begin
if bFullPath then
aFiles.Add(sPath+SearchRec.Name)
else
aFiles.Add(SearchRec.Name);

iIndex := FindNext(SearchRec);
end;

FindClose(SearchRec);
end;


procedure TDmFemalog.GetSubDirectories(const directory : string; var list : TStringList;Attr: Integer);
var
   sr : TSearchRec;
begin
   try
     if FindFirst(IncludeTrailingPathDelimiter(directory) + '*.*', Attr, sr)=1 then
       Exit
     else
     repeat
       if (sr.Attr=Attr ) AND (sr.Name<>'.') AND (sr.Name<>'..') then
         List.Add(sr.Name);

     until FindNext(sr)<> 0;
   finally
     SysUtils.FindClose(sr) ;
   end;
end;


function TDmFemalog.EncodeFile(const FileName: string): AnsiString;
var
  LStream: TMemoryStream;
begin
  LStream := TMemoryStream.Create;
  try
    LStream.LoadFromFile(Filename);
    Result := EncodeBase64(LStream.Memory, LStream.Size);
  finally
    LStream.Free;
  end;
end;

procedure TDmFemalog.DecodeBaseToFile(const FileName: string;
  const EncodedString: AnsiString);
var
  bytes: TBytes;
  Stream: TFileStream;
begin
  bytes := DecodeBase64(EncodedString);
  Stream := TFileStream.Create(FileName, fmCreate);
  try
    if bytes<>nil then
      Stream.WriteBuffer(bytes[0], Length(bytes));
  finally
    Stream.Free;
  end;
end;

function TDmFemalog.MesNombre(const mes:integer):string;
var
 cad:string;
begin
  case mes of
    1:cad:='Enero';
    2:cad:='Febrero';
    3:cad:='Marzo';
    4:cad:='Abril';
    5:cad:='Mayo';
    6:cad:='Junio';
    7:cad:='Julio';
    8:cad:='Agosto';
    9:cad:='Septiembre';
    10:cad:='Octubre';
    11:cad:='Noviembre';
    12:cad:='Diciembre';
  end;
  Result:=cad;
end;

function TDmFemalog.operador_bloqueado(const operador, origen, destino, tipo:integer):boolean;
var
  fropban: Tfropban;
begin
  if operador=0 then
   Result:=true
  else
  begin
   Application.CreateForm(Tfropban, fropban);
   fropban.remitente:=origen;
   fropban.destinatario:=destino;
   fropban.tipo:=tipo;
   fropban.spchaban.Connection:=DmFemalog.fematrack;
   if fropban.checaban then
    begin
     if fropban.ShowModal=mrok then
       Result:=true
      else
      Result:=false;
    end
    else
     result:=true;
  end;

end;

function TDmFemalog.BuscarPalabra(const archivo:TStringlist;const segmento:string):boolean;
var
 x,x1,x2,I:integer;
 cad,segbusca:string;
begin
  x1:=0;
  x:=0;
  segbusca:='';
  for I := 0 to archivo.Count - 1 do
   if copy(archivo.Strings[i],0,length(trim(segmento)))=trim(segmento) then
    begin
      segbusca:=archivo.Strings[i];
      break;
    end;
 if segbusca<>'' then
    Result:=true
 else
   Result:=false;
end;

procedure TDmFemalog.ExcelSave(agrid:TcxGrid;hdw:Cardinal);
var
  XLApp: OLEVariant;
begin
  savexls.FileName:='';
  savexls.InitialDir:=DmFemalog.PathToMyDocuments;
  if  savexls.Execute(hdw) then
   begin
    ExportGridToXLSX(savexls.FileName,agrid,true,true,true,'xlsx');
  //  ExportGridToHTML(savexls.FileName,agrid,true,true,'.xlsx');
   // ExportGridToExcel(savexls.FileName,agrid);
    XLApp := CreateOleObject('Excel.Application');
    XLApp.Workbooks.open(savexls.FileName) ;
    XLApp.visible := true;
   end;
end;

function TDmFemalog.Rangofechas(var fechaini: TDateTime; var fechafin: TDateTime;caption:string):boolean;
var
 RangoFechat:TRangoFechat;
begin
   Application.CreateForm(TRangoFechat,RangoFechat);
   RangoFechat.Caption:=caption;
   if RangoFechat.ShowModal=mrok then
    begin
      fechaini:=RangoFechat.edfechaini.ValueDate;
      fechafin:=RangoFechat.edfechafin.ValueDate;
      rangofechas:=true;
    end
   else
     rangofechas:=false;
   RangoFechat.Destroy

end;

procedure TDmFemalog.Alerta(const mensaje1,mensaje2,mensaje3:String);
var
  frAlerta: TfrAlerta;
  x:integer;
begin
   Application.CreateForm(TfrAlerta, frAlerta);
   fralerta.mensajel(mensaje1);
   fralerta.mensajel('');
   fralerta.mensajel(mensaje2);
   fralerta.mensajel('');
   fralerta.mensajel(mensaje3);
   fralerta.ShowModal;
   fralerta.Destroy;
end;

procedure TDmFemalog.Alerta(const mensaje1,mensaje2:String);
var
  frAlerta: TfrAlerta;
  x:integer;
begin
   Application.CreateForm(TfrAlerta, frAlerta);
   fralerta.mensajel(mensaje1);
   fralerta.mensajel('');
   fralerta.mensajel(mensaje2);
   fralerta.ShowModal;
   fralerta.Destroy;
end;


procedure TDmFemalog.Alerta(const mensaje: string);
var
  frAlerta: TfrAlerta;
begin
   Application.CreateForm(TfrAlerta, frAlerta);
   fralerta.mensaje(mensaje);
   fralerta.ShowModal;
   fralerta.Destroy;
end;

function TDmFemalog.CapturaDato(const nombre,nocap:string; var dato:string):integer;
var
  frcapdato: Tfrcapdato;
  res:integer;
begin
    Application.CreateForm(Tfrcapdato, frcapdato);
    frcapdato.lbnombre.Caption:=nombre;
    frcapdato.tipo:=1;
    frcapdato.nocap:=nocap;
    res:=frcapdato.ShowModal;
    dato:=frcapdato.eddato.Text;
    frcapdato.destroy;
    CapturaDato:=res;

end;

function TDmFemalog.CapturaDato2(const nombre,nocap:string; var dato:string):integer;
var
  frcapdato: Tfrcapdato;
  res:integer;
begin
    Application.CreateForm(Tfrcapdato, frcapdato);
    frcapdato.lbnombre.Caption:=nombre;
    frcapdato.tipo:=1;
    frcapdato.nocap:=nocap;
    frcapdato.eddato.NumbersOnly:=true;
    res:=frcapdato.ShowModal;
    dato:=frcapdato.eddato.Text;
    frcapdato.destroy;
    CapturaDato2:=res;
end;

function TDmFemalog.CapturaDato3(const nombre1,nombre,nocap1,nocap:string; var dato1,dato:string):integer;
var
  frcapdato: Tfrcapdato;
  res:integer;
begin
    Application.CreateForm(Tfrcapdato, frcapdato);
    frcapdato.lbnombre1.Caption:=nombre1;
    frcapdato.lbnombre.Caption:=nombre;
    frcapdato.tipo:=2;
    frcapdato.nocap1:=nocap1;
    frcapdato.nocap:=nocap;
    //frcapdato.eddato.NumbersOnly:=true;
    res:=frcapdato.ShowModal;
    dato1:=frcapdato.eddato1.Text;
    dato:=frcapdato.eddato.Text;
    frcapdato.destroy;
    CapturaDato3:=res;
end;

function TDmFemalog.CapturaDato4(const nombre1,nombre,nocap1,nocap:string; var dato1,dato:string):integer;
var
  frcapdato: Tfrcapdato;
  res:integer;
begin
    Application.CreateForm(Tfrcapdato, frcapdato);
    frcapdato.lbnombre1.Caption:=nombre1;
    frcapdato.lbnombre.Caption:=nombre;
    frcapdato.tipo:=2;
    frcapdato.nocap1:=nocap1;
    frcapdato.nocap:=nocap;
//    frcapdato.eddato1.NumbersOnly:=true;
    frcapdato.eddato1.EditType:=etFloat;
    res:=frcapdato.ShowModal;
    dato1:=frcapdato.eddato1.Text;
    dato:=frcapdato.eddato.Text;
    frcapdato.destroy;
    CapturaDato4:=res;
end;

function TDmFemalog.CapturaDato5(const nombre,nocap:string; var dato:integer):integer;
var
  frcapdato: Tfrcapdato;
  res:integer;
begin
    Application.CreateForm(Tfrcapdato, frcapdato);
    frcapdato.lbnombre.Caption:=nombre;
    frcapdato.tipo:=1;
    frcapdato.nocap:=nocap;
    frcapdato.eddato.NumbersOnly:=true;
    res:=frcapdato.ShowModal;
    dato:= strtoint(frcapdato.eddato.Text);
    frcapdato.destroy;
    CapturaDato5:=res;
end;

function TDmFemalog.Observaciones(var observa:string):integer;
var
  frcapdato: Tfrcapdato;
  res:integer;
begin
    Application.CreateForm(Tfrcapdato, frcapdato);
   { frcapdato.lbnombre.Visible:=false;
    frcapdato.lbnombre1.Visible:=false;
    frcapdato.eddato.Visible:=false;
    frcapdato.eddato1.Visible:=false;
    frcapdato.lbobserva.Visible:=true;
    frcapdato.edobserva.Visible:=true; }
    frcapdato.tipo:=3;
    frcapdato.edobserva.Text:=observa;
    res:=frcapdato.ShowModal;
    observa:=frcapdato.edobserva.Text;
    frcapdato.destroy;
    Observaciones:=res;
end;

procedure TDmFemalog.addParametro(VAR Query: TADOQuery; Nombre: string;
  dType: TDataType; Direc: TParameterDirection; valor: variant);
begin
  with Query.Parameters.AddParameter do
  begin
    DataType := dType;
    Direction := Direc;
    Name := Nombre;
    Value := valor;
  end;
end;

constructor Tcorreos.Create(owner: TObject);
begin
  body := TStringList.Create;
  recipe := TStringList.Create;
  body.Clear;
  recipe.Clear;
  subject := '';
  para := '';
end;

procedure Tcorreos.inicia;
begin
  body.Clear;
  recipe.Clear;
  subject := '';
  para := '';
end;

destructor Tcorreos.Destroy;
begin
  body.free;
  recipe.free;
  inherited Destroy;
end;


function TDmFemalog.getIPs: Tstrings;
type
  TaPInAddr = array [0 .. 10] of PInAddr;
  PaPInAddr = ^TaPInAddr;
var
  phe: PHostEnt;
  pptr: PaPInAddr;
  Buffer: array [0 .. 63] of Char;
  I: integer;
  GInitData: TWSAData;
begin
  WSAStartup($101, GInitData);
  Result := TStringList.Create;
  Result.Clear;
  GetHostName(@Buffer, SizeOf(Buffer));
  phe := GetHostByName(@Buffer);
  if phe = nil then
    Exit;
  pptr := PaPInAddr(phe^.h_addr_list);
  I := 0;
  while pptr^[I] <> nil do
  begin
    Result.Add(inet_ntoa(pptr^[I]^));
    Inc(I);
  end;
  WSACleanup;
end;

constructor TDmFemalog.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  derechos:=TDerechos.Create(aowner);
end;

function TDmFemalog.getdate: tdatetime;
var
  fecha: tdatetime;
begin
  spfechahora.Active := true;;
  fecha := spfechahora.FieldByName('fecha').AsDateTime;
  spfechahora.Active := false;
  getdate := fecha;
end;

function TDmFemalog.formatofecha(const formato: integer;
  fecha: tdatetime): string;
const
  dias: array [1 .. 7] of string = ('Domingo', 'Lunes', 'Martes', 'Miercoles',
    'Jueves', 'Viernes', 'Sabado');
  meses: array [1 .. 12] of string = ('Enero', 'Febrero', 'Marzo', 'Abril',
    'Mayo', 'Junio', 'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre',
    'Diciembre');
  meses2: array [1 .. 12] of string = ('Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun',
    'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic');
var
  dia, m, y, d: word;
  cad: string;
begin
  dia := DayOfWeek(fecha);
  decodedate(fecha, y, m, d);
  case formato of
    1:
      begin
        cad := dias[dia] + ', ' + inttostr(d) + ' de ' + meses[m] + ' de ' +
          inttostr(y);
      end;
    2:
      begin
        if d < 10 then
          cad := '0' + inttostr(d)
        else
          cad := inttostr(d);
        if m < 10 then
          cad := cad + '/0' + inttostr(m)
        else
          cad := cad + '/' + inttostr(m);
        cad := cad + '/' + inttostr(y);
      end;
    3:
      cad := meses[m];
    4:
      begin
        if d < 10 then
          cad := '0' + inttostr(d)
        else
          cad := inttostr(d);

        cad := cad + '/' + meses2[m];

        cad := cad + '/' + inttostr(y);
      end;
  end;
  Result := cad;
end;

function TDmFemalog.fcompara(const fecha1, fecha2: tdatetime): integer;
var
  x1, x2: Largeint;
  r: integer;
begin
  x1 := trunc(fecha1);
  x2 := trunc(fecha2);
  if x1 > x2 then
    r := 1
  else if x1 < x2 then
    r := -1
  else
    r := 0;
  fcompara := r;
end;

procedure TDmFemalog.fematrackAfterDisconnect(Sender: TObject);
begin
  if conecta then
    fematrack.Connected := true;
end;

procedure TDmFemalog.StartTran;
begin
  // dtfemalog.StartTransaction;
  fematrack.BeginTrans;
end;

procedure TDmFemalog.RollTran;
begin
  // dtfemalog.Rollback;
  fematrack.RollbackTrans;
end;

procedure TDmFemalog.CommTran;
begin
  // dtfemalog.Commit;
  fematrack.CommitTrans;
end;

procedure TDmFemalog.StartTran2;
begin
  fematrack.BeginTrans;
end;

procedure TDmFemalog.RollTran2;
begin
  fematrack.RollbackTrans;
end;

procedure TDmFemalog.CommTran2;
begin
  fematrack.CommitTrans;
end;

function TDmFemalog.GetEmpresa: integer;
begin
  Result := Derechos.Empresa;
end;

function TDmFemalog.GetOficina: integer;
begin
  Result := Derechos.Oficina;
end;

function TDmFemalog.GetRecolecta : boolean;
begin
  Result := Derechos.recolecta;
end;

function TDmFemalog.GetPrevalida : boolean;
begin
  Result := Derechos.Prevalida;
end;

function TDmFemalog.GetEmOriginal: integer;
begin
  Result := Derechos.EmOriginal;
end;

function TDmFemalog.GetOfOriginal: integer;
begin
  Result := Derechos.OfOriginal;
end;

function TDmFemalog.GetPuesto: integer;
begin
  Result := Derechos.Puesto;
end;

function TDmFemalog.GetGrupo: integer;
begin
  Result := Derechos.Grupo;
end;

function TDmFemalog.GetOficina2: string;
begin
  Result := Derechos.nOficina;
end;

function TDmFemalog.GetUsuario: integer;
begin
  Result := Derechos.Usuario;
end;

function TDmFemalog.NumLetra(const mNum: Currency;
  const iIdioma, Moneda: Smallint): String;
const
  iTopFil: Smallint = 6;
  iTopCol: Smallint = 10;
  iModo = 1;
  aCastellano: array [0 .. 5, 0 .. 9] of PChar = (('UNA ', 'DOS ', 'TRES ',
    'CUATRO ', 'CINCO ', 'SEIS ', 'SIETE ', 'OCHO ', 'NUEVE ', 'UN '),
    ('ONCE ', 'DOCE ', 'TRECE ', 'CATORCE ', 'QUINCE ', 'DIECISEIS ',
    'DIECISIETE ', 'DIECIOCHO ', 'DIECINUEVE ', ''),
    ('DIEZ ', 'VEINTE ', 'TREINTA ', 'CUARENTA ', 'CINCUENTA ', 'SESENTA ',
    'SETENTA ', 'OCHENTA ', 'NOVENTA ', 'VEINTI'),
    ('CIEN ', 'DOSCIENTAS ', 'TRESCIENTAS ', 'CUATROCIENTAS ', 'QUINIENTAS ',
    'SEISCIENTAS ', 'SETECIENTAS ', 'OCHOCIENTAS ', 'NOVECIENTAS ', 'CIENTO '),
    ('CIEN ', 'DOSCIENTOS ', 'TRESCIENTOS ', 'CUATROCIENTOS ', 'QUINIENTOS ',
    'SEISCIENTOS ', 'SETECIENTOS ', 'OCHOCIENTOS ', 'NOVECIENTOS ', 'CIENTO '),
    ('MIL ', 'MILLON ', 'MILLONES ', 'CERO ', 'Y ', 'UNO ', 'DOS ', 'CON ',
    '', ''));
  aCatalan: array [0 .. 5, 0 .. 9] of PChar = (('ONE ', 'TWO ', 'THREE ',
    'FOUR ', 'FIVE ', 'SIX ', 'SEVEN ', 'EIGHT ', 'NINE ', 'ONE '),
    ('ELEVEN ', 'TWELVE ', 'THIRTEEN ', 'FOURTEEN ', 'FIFTEEN ', 'SIXTEEN ',
    'SEVENTEEN ', 'EIGHTEEN ', 'NINETEEN ', ''), ('TEN ', 'TWENTY ', 'THIRTY ',
    'FORTY ', 'FIFTY ', 'SIXTY ', 'SEVENTY ', 'EIGHTY ', 'NINETY ', 'TWENTY '),
    ('ONE HUNDRED ', 'TWO HUNDRED ', 'THREE HUNDRED ', 'FOUR HUNDRED ',
    'FIVE HUNDRED ', 'SIX HUNDRED ', 'SEVEN HUNDRED ', 'EIGHT HUNDRED ',
    'NINE HUNDRED ', 'ONE HUNDRED '), ('ONE HUNDRED ', 'TWO HUNDRED ',
    'THREE HUNDRED ', 'FOUR HUNDRED ', 'FIVE HUNDRED ', 'SIX HUNDRED ',
    'SEVEN HUNDRED ', 'EIGHT HUNDRED ', 'NINE HUNDRED ', 'ONE HUNDRED '),
    ('THOUSAND ', 'MILLON ', 'BILLON ', 'ZERO ', ' ', 'ONE ', 'TWO ',
    'WITH ', '', ''));
var
  aTexto: array [0 .. 5, 0 .. 9] of PChar;
  cTexto, cNumero: String;
  iPos, cen: integer;
  icentimos: Currency;
  bHayCentimos, bHaySigni: boolean;

  (* *********************************** *)
  (* Cargar Textos según Idioma / Modo *)
  (* *********************************** *)

  procedure NumLetra_CarTxt;
  var
    I, j: Smallint;
  begin
    (* Asignación según Idioma *)

    for I := 0 to iTopFil - 1 do
      for j := 0 to iTopCol - 1 do
        case iIdioma of
          1:
            aTexto[I, j] := aCastellano[I, j];
          2:
            aTexto[I, j] := aCatalan[I, j];
        else
          aTexto[I, j] := aCastellano[I, j];
        end;

    (* Asignación si Modo Masculino *)

    if (iModo = 1) then
    begin
      for j := 0 to 1 do
        aTexto[0, j] := aTexto[5, j + 5];

      for j := 0 to 9 do
        aTexto[3, j] := aTexto[4, j];
    end;
  end;

(* ************************** *)
(* Traducir Dígito -Unidad- *)
(* ************************** *)

  procedure NumLetra_Unidad;
  begin
    if not((cNumero[iPos] = '0') or (cNumero[iPos - 1] = '1') or
      ((Copy(cNumero, iPos - 2, 3) = '001') and
      ((iPos = 3) or (iPos = 9)))) then
      if (cNumero[iPos] = '1') and (iPos <= 6) then
        cTexto := cTexto + aTexto[0, 9]
      else
        cTexto := cTexto + aTexto[0, StrToInt(cNumero[iPos]) - 1];

    if ((iPos = 3) or (iPos = 9)) and (Copy(cNumero, iPos - 2, 3) <> '000') then
      cTexto := cTexto + aTexto[5, 0];

    if (iPos = 6) then
      if (Copy(cNumero, 1, 6) = '000001') then
        cTexto := cTexto + aTexto[5, 1]
      else
        cTexto := cTexto + aTexto[5, 2];
  end;

(* ************************** *)
(* Traducir Dígito -Decena- *)
(* ************************** *)

  procedure NumLetra_Decena;
  begin
    if (cNumero[iPos] = '0') then
      Exit
    else if (cNumero[iPos + 1] = '0') then
      cTexto := cTexto + aTexto[2, StrToInt(cNumero[iPos]) - 1]
    else if (cNumero[iPos] = '1') then
      cTexto := cTexto + aTexto[1, StrToInt(cNumero[iPos + 1]) - 1]
    else if (cNumero[iPos] = '2') then
      cTexto := cTexto + aTexto[2, 9]
    else
      cTexto := cTexto + aTexto[2, StrToInt(cNumero[iPos]) - 1] + aTexto[5, 4];
  end;

(* *************************** *)
(* Traducir Dígito -Centena- *)
(* *************************** *)

  procedure NumLetra_Centena;
  var
    iPos2: Smallint;
  begin
    if (cNumero[iPos] = '0') then
      Exit;

    iPos2 := 4 - Ord(iPos > 6);

    if (cNumero[iPos] = '1') and (Copy(cNumero, iPos + 1, 2) <> '00') then
      cTexto := cTexto + aTexto[iPos2, 9]
    else
      cTexto := cTexto + aTexto[iPos2, StrToInt(cNumero[iPos]) - 1];
  end;

(* ************************************ *)
(* Eliminar Blancos previos a guiones *)
(* ************************************ *)

  procedure NumLetra_BorBla;
  var
    I: Smallint;
  begin
    I := Pos(' -', cTexto);

    while (I > 0) do
    begin
      Delete(cTexto, I, 1);
      I := Pos(' -', cTexto);
    end;
  end;

begin
  (* Control de Argumentos *)

  if (mNum < 0.00) or (mNum > 999999999999.99) or (iIdioma < 1) or (iIdioma > 2)
    or (iModo < 1) or (iModo > 2) then
  begin
    Result := 'ERROR EN ARGUMENTOS';
    Abort;
  end;

  (* Cargar Textos según Idioma / Modo *)

  NumLetra_CarTxt;

  (* Bucle Exterior -Tratamiento Céntimos- *)
  (* NOTA: Se redondea a dos dígitos decimales *)

  cNumero := Trim(Format('%12.0f', [Int(mNum)]));
  cNumero := StringOfChar('0', 12 - Length(cNumero)) + cNumero;
  icentimos := Int((mNum - Int(mNum)) * 100);
  cen := trunc(icentimos);
  // truc((Frac(mNum) * 100));
  // + 0.5);

  repeat
    (* Detectar existencia de Céntimos *)

    // if (iCentimos <> 0) then
    // bHayCentimos := True
    // else
    bHayCentimos := false;

    (* Bucle Interior -Traducción- *)

    bHaySigni := false;

    for iPos := 1 to 12 do
    begin
      (* Control existencia Dígito significativo *)

      if not(bHaySigni) and (cNumero[iPos] = '0') then
        Continue
      else
        bHaySigni := true;

      (* Detectar Tipo de Dígito *)

      case ((iPos - 1) mod 3) of
        0:
          NumLetra_Centena;
        1:
          NumLetra_Decena;
        2:
          NumLetra_Unidad;
      end;
    end;

    (* Detectar caso 0 *)

    if (cTexto = '') then
      cTexto := aTexto[5, 3];

    (* Traducir Céntimos -si procede- *)
    if Moneda = 1 then
      cTexto := cTexto + ' PESOS'
    ELSE
      cTexto := cTexto + ' DOLARES';

    if icentimos >= 10 then
      cTexto := cTexto + ' ' + inttostr(cen) + '/100'
    else if icentimos <> 0 then
      cTexto := cTexto + ' 0' + inttostr(cen) + '/100'
    else
      cTexto := cTexto + ' 00/100';
    // aTexto[5, 7];
    // cNumero := Trim(Format('%.12d', [iCentimos]));
    icentimos := 0;
    // end;
    if iIdioma = 1 then
      cTexto := cTexto + ' CENTAVOS'
    ELSE
      cTexto := cTexto + ' CENTS';
  until not(bHayCentimos);

  (* Eliminar Blancos innecesarios -sólo Catalán- *)

  if (iIdioma = 2) then
    NumLetra_BorBla;

  (* Retornar Resultado *)

  Result := Trim(cTexto);
end;

procedure TDmFemalog.dtFemalog2AfterDisconnect(Sender: TObject);
begin
  // if conecta then
  // dtfemalog2.Connected:=true;

end;

{function TDmFemalog.exportab(tab: Ttable; SFile: string): boolean;
begin
//  exporta(Tadotable(tab), SFile);
    savexls.FileName:='';
    savexls.InitialDir:=DmFemalog.PathToMyDocuments;
    qrexport.DataSet:=tab;


    if savexls.Execute then
     begin
      qrexport.FileName:=savexls.FileName;
      qrexport.Execute;

     end;
end;
 }
function TDmFemalog.exportab(tab: Tadotable; SFile: string): boolean;
begin
   savexls.FileName:='';
    savexls.InitialDir:=DmFemalog.PathToMyDocuments;
    qrexport.DataSet:=tab;
    if savexls.Execute then
     begin
      qrexport.FileName:=savexls.FileName;
      qrexport.Execute;
     end;
 // exporta(tab, SFile);

end;

//function TDmFemalog.exportab(tab: TADOQuery; SFile: string): boolean;
//begin
 // exporta(Tadotable(tab), SFile);

//end;

function TDmFemalog.exportab(tab: TADOQuery;SFile: string): boolean;
begin
   // exporta(Tadotable(tab), SFile);
    savexls.FileName:='';
    savexls.InitialDir:=DmFemalog.PathToMyDocuments;
    qrexport.DataSet:=tab;
    if sfile='123' then
      begin
       qrexport.Formats.BooleanTrue:='Si';
       qrexport.Formats.BooleanFalse:=' ';
      end;
    if savexls.Execute then
     begin
      qrexport.FileName:=savexls.FileName;
      qrexport.Execute;
     end;
end;




function TDmFemalog.exporta(tab: Tadotable; SFile: string): boolean;
const
  xlCellTypeLastCell = $0000000B;
var
  XLApp, XlSheet, XlBook: OLEVariant;
  x, r: integer;
  d, m, y, h, mm, S: word;
begin
  Result := false;
  XLApp := CreateOleObject('Excel.Application');
  try
    XlBook := XLApp.WorkBooks.Add;
    XlSheet := XlBook.worksheets.Add;
    x := 2;

    tab.First;
    while not tab.Eof do
    begin
      for r := 1 to tab.FieldCount do
      begin
        if tab.Fields[r - 1].DataType = ftString then
          XlSheet.Cells.Item[x, r].Value := '' + tab.Fields[r - 1].AsString
        else
          XlSheet.Cells.Item[x, r].Value := tab.Fields[r - 1].AsString;
        if tab.Fields[r - 1].DataType = ftdatetime then
        begin
          decodedate(tab.Fields[r - 1].AsDateTime,y,m,d);
         if y<>1899 then
          begin
          XlSheet.Cells.Item[x, r].NumberFormat := 'dd/mm/aaaa HH:mm';
          XlSheet.Cells.Item[x, r].Value := tab.Fields[r - 1].AsDateTime;
          end
          else
           XlSheet.Cells.Item[x, r].Value :='';
          // formatofecha(4,tab.Fields[r-1].AsDateTime)+' '+FormatDateTime('HH:mm',tab.Fields[r-1].AsDateTime);
          // FormatDateTime('dd/MMM/yyyy HH:mm', tab.Fields[r-1].AsDateTime);
        end;
        if (tab.Fields[r - 1].FieldName = 'pordif') or
          (tab.Fields[r - 1].FieldName = 'idleper') or
          (tab.Fields[r - 1].FieldName = 'perCruise') or
          (tab.Fields[r - 1].FieldName = 'perUcambio') then
          XlSheet.Cells.Item[x, r].NumberFormat := '#.00%';
      end;
      tab.Next;
      Inc(x, 1);
    end;

  finally

    for r := 1 to tab.FieldCount do
    begin
      XlSheet.Cells.Item[1, r].Value := tab.Fields[r - 1].FieldName;
      XlSheet.Cells[1, r].Interior.ColorIndex := 39;
    end;
    XlSheet.range['A1:z1000'].Columns.AutoFit;
    XLApp.visible := true;

    // XlApp.ActiveWorkBook.SaveAs(SFile);
    // XlSheet.PrintPreview;
    // XlApp.visible:=true;
    // XlApp.destroy;
  end;

end;

function TDmFemalog.PathToMyDocuments: string;
// this function requires ShlObj to be in uses clause
var
  Path: PChar;
  idList: PItemIDList;
begin
  GetMem(Path, 10000);
  // see C:\Program Files\Common Files\Borland Shared\MSHelp\win32.hlp
  // for info on these functions and constants.
  SHGetSpecialFolderLocation(0, CSIDL_PERSONAL, idList);
  SHGetPathFromIDList(idList, Path);
  Result := string(Path);
  FreeMem(Path);
end;

function TDmFemalog.MyGetTempFile(const APrefix: string): string;
var
  MyBuffer, MyFileName: array[0..MAX_PATH] of char;
begin
  FillChar(MyBuffer, MAX_PATH, 0);
  FillChar(MyFileName, MAX_PATH, 0);
//  GetTempPath(SizeOf(MyBuffer), MyBuffer);
 // GetTempFileName(MyBuffer, APrefix, 0, MyFileName);
  Result := MyFileName;
end;


function TDmFemalog.GetTempDirectory: String;
var
  tempFolder: array[0..MAX_PATH] of Char;
begin
 // GetTempPath(MAX_PATH, @tempFolder);
  result := StrPas(tempFolder);
end;

function TDmFemalog.ValidEmail2(email: string): boolean;
var
  RegPattern: String;
  band:boolean;
begin
  RegPattern:='^([0-9a-zA-Z]([-.\w]*[0-9a-zA-Z])*@([0-9a-zA-Z][-\w]*[0-9a-zA-Z]\.)+[a-zA-Z]{2,6})$';
  band:=false;
    try
    //Remy example is valid but fails..
    if TRegEx.IsMatch(email, RegPattern) then
      band:=true
    else
      band:=false;
  except
    on E: Exception do ShowMessage(E.ClassName+ ': '+E.Message);

  end;
   result:=band;
end;

function TDmFemalog.ValidEmail(email: string): boolean;

// Returns True if the email address is valid

// Author: Ernesto D'Spirito

const

  // Valid characters in an "atom"

  atom_chars = [#33 .. #255] - ['(', ')', '<', '>', '@', ',', ';', ':',

    '\', '/', '"', '.', '[', ']', #127];

  // Valid characters in a "quoted-string"

  quoted_string_chars = [#0 .. #255] - ['"', #13, '\'];

  // Valid characters in a subdomain

  letters = ['A' .. 'Z', 'a' .. 'z'];

  letters_digits = ['0' .. '9', 'A' .. 'Z', 'a' .. 'z'];

  subdomain_chars = ['-', '0' .. '9', 'A' .. 'Z', 'a' .. 'z'];

type

  States = (STATE_BEGIN, STATE_ATOM, STATE_QTEXT, STATE_QCHAR, STATE_QUOTE,
    STATE_LOCAL_PERIOD, STATE_EXPECTING_SUBDOMAIN, STATE_SUBDOMAIN,
    STATE_HYPHEN);
var

  State: States;
  I, n, subdomains: integer;
  c: Char;
begin
  State := STATE_BEGIN;
  n := Length(email);
  I := 1;
  subdomains := 1;
  while (I <= n) do
  begin
    c := email[I];
    case State of
      STATE_BEGIN:
        if charinset(c,atom_chars) then
          State := STATE_ATOM
        else if c = '"' then
          State := STATE_QTEXT
        else
          break;
      STATE_ATOM:
        if c = '@' then
          State := STATE_EXPECTING_SUBDOMAIN
        else if c = '.' then
          State := STATE_LOCAL_PERIOD
        else if not charinset(c,atom_chars) then
          break;
      STATE_QTEXT:
        if c = '\' then
          State := STATE_QCHAR
        else if c = '"' then
          State := STATE_QUOTE
        else if not charinset(c,quoted_string_chars) then
          break;

      STATE_QCHAR:

        State := STATE_QTEXT;

      STATE_QUOTE:

        if c = '@' then

          State := STATE_EXPECTING_SUBDOMAIN

        else if c = '.' then

          State := STATE_LOCAL_PERIOD

        else

          break;

      STATE_LOCAL_PERIOD:

        if charinset(c, atom_chars) then

          State := STATE_ATOM

        else if c = '"' then

          State := STATE_QTEXT

        else

          break;

      STATE_EXPECTING_SUBDOMAIN:

        if charinset(c,letters) then

          State := STATE_SUBDOMAIN

        else

          break;

      STATE_SUBDOMAIN:

        if c = '.' then
        begin

          Inc(subdomains);

          State := STATE_EXPECTING_SUBDOMAIN

        end
        else if c = '-' then

          State := STATE_HYPHEN

        else if not charinset(c,letters_digits) then

          break;

      STATE_HYPHEN:

        if charinset(c,letters_digits) then

          State := STATE_SUBDOMAIN

        else if c <> '-' then

          break;

    end;

    Inc(I);

  end;

  if I <= n then

    Result := false

  else

    Result := (State = STATE_SUBDOMAIN) and (subdomains >= 2);

end;

function TDmFemalog.GetNextToken(Const S: string; Separator: Char;
  var StartPos: integer): String;
var
  Index: integer;
begin
  Result := '';

  { Step over repeated separators }
  While (S[StartPos] = Separator) and (StartPos <= Length(S)) do
    StartPos := StartPos + 1;

  if StartPos > Length(S) then
    Exit;

  { Set Index to StartPos }
  Index := StartPos;

  { Find the next Separator }
  While (S[Index] <> Separator) and (Index <= Length(S)) do
    Index := Index + 1;

  { Copy the token to the Result }
  Result := Copy(S, StartPos, Index - StartPos);

  { SetStartPos to next Character after the Separator }
  StartPos := Index + 1;
end;

procedure TDmFemalog.Split(const S: String; Separator: Char;
  MyStringList: TStringList);
var
  Start: integer;
begin
  Start := 1;
  While Start <= Length(S) do
    MyStringList.Add(GetNextToken(S, Separator, Start));
end;

function TDmFemalog.CapturaFechaHora(const nombre1,nombre,nocap1,nocap:string; var dato:Tdatetime):integer;
var
  frcapdato: Tfrcapdato;
  res:integer;
begin
    Application.CreateForm(Tfrcapdato, frcapdato);
    frcapdato.lbnombre1.Caption:=nombre1;
    frcapdato.lbnombre.Caption:=nombre;
    frcapdato.tipo:=2;
    frcapdato.nocap1:=nocap1;
    frcapdato.nocap:=nocap;
    //frcapdato.eddato.NumbersOnly:=true;
    frcapdato.eddato1.Edittype:=etdate;
    frcapdato.eddato.Edittype:=ettime;
    frcapdato.eddato.width:=60;
    res:=frcapdato.ShowModal;
    dato:=strtodatetime(frcapdato.eddato1.Text+' '+frcapdato.eddato.Text);
    frcapdato.destroy;
    CapturaFechaHora:=res;
end;

function TDmFemalog.CapturaFecha(const nombre,nocap:string; var dato:Tdatetime):integer;
var
  frcapdato: Tfrcapdato;
  res:integer;
begin
    Application.CreateForm(Tfrcapdato, frcapdato);
    frcapdato.lbnombre.Caption:=nombre;
    frcapdato.tipo:=1;
    frcapdato.nocap:=nocap;
    frcapdato.eddato.edittype:=etdate;
    res:=frcapdato.ShowModal;
    dato:=frcapdato.eddato.ValueDate;
    frcapdato.destroy;
    CapturaFecha:=res;
end;

function TDmFemalog.AddToken(const aToken, S: String; Separator: Char;
  StringLimit: integer): String;
begin
  if Length(aToken) + Length(S) < StringLimit then
  begin
    { Add a separator unless the
      Result string is empty }
    if S = '' then
      Result := ''
    else
      Result := S + Separator;

    { Add the token }
    Result := Result + aToken;
  end
  else
    { if the StringLimit would be
      exceeded, raise an exception }
    Raise Exception.Create('Cannot add token');
end;
{ SplitFns }

end.
