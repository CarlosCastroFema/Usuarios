unit RangoFechas;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, EditNew, Edfm;

type
  TRangoFechat = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    edfechaini: TEdfm;
    edfechafin: TEdfm;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;



implementation

{$R *.dfm}

procedure TRangoFechat.BitBtn1Click(Sender: TObject);
begin
   if edfechaini.ValueDate>edfechafin.ValueDate then
   begin
     messagebox(handle,'Fecha inicial debe ser menor o igual que fecha final','Error',mb_ok+mb_iconerror);
     edfechaini.SetFocus;
     exit;
   end;
   modalresult:=mrok;
end;

procedure TRangoFechat.BitBtn2Click(Sender: TObject);
begin
  modalresult:=mrcancel;
end;

end.
