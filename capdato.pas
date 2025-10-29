unit capdato;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, EditNew, Edfm, mefm;

type
  Tfrcapdato = class(TForm)
    lbnombre: TLabel;
    eddato: TEdfm;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    lbobserva: TLabel;
    edobserva: Tmefm;
    lbnombre1: TLabel;
    eddato1: TEdfm;
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    tipo:integer;
    nocap1,nocap:string;
  end;


implementation

{$R *.dfm}

procedure Tfrcapdato.BitBtn1Click(Sender: TObject);
begin
  modalresult:=mrcancel;
end;

procedure Tfrcapdato.BitBtn2Click(Sender: TObject);
begin
 if tipo=1 then
  begin
  if eddato.Text='' then
   begin
     Messagebox(handle,pchar(nocap),'Error',mb_iconerror+mb_ok);
     exit;
   end;
  end
  else
  if tipo=2 then
   begin
     if eddato1.Text='' then
      begin
        Messagebox(handle,pchar(nocap1),'Error',mb_iconerror+mb_ok);
        exit;
      end;
     if eddato.Text='' then
      begin
        Messagebox(handle,pchar(nocap),'Error',mb_iconerror+mb_ok);
        exit;
      end;

   end
  else
   begin
    if edobserva.Text='' then
   begin
     Messagebox(handle,'Capture la Observacion','Error',mb_iconerror+mb_ok);
     exit;
   end;
   end;



  modalresult:=mrok;
end;

procedure Tfrcapdato.FormCreate(Sender: TObject);
begin
  tipo:=1;
end;

procedure Tfrcapdato.FormShow(Sender: TObject);
begin
 if tipo=1 then
  begin
    lbobserva.Enabled:=false;
    lbobserva.Visible:=false;
    edobserva.Enabled:=false;
    edobserva.Visible:=false;
    lbnombre1.Enabled:=false;
    lbnombre1.Visible:=false;
    eddato1.Enabled:=false;
    eddato1.Visible:=false;
  end
  else
   if tipo=2 then
  begin
    lbobserva.Enabled:=false;
    lbobserva.Visible:=false;
    edobserva.Enabled:=false;
    edobserva.Visible:=false;
  end
   else
    begin
     lbnombre.Enabled:=false;
     lbnombre.Visible:=false;
     eddato.Enabled:=false;
     eddato.Visible:=false;
     lbnombre1.Enabled:=false;
     lbnombre1.Visible:=false;
     eddato1.Enabled:=false;
     eddato1.Visible:=false;
    end;
end;

end.
