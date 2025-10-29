unit OperaBan;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Data.DB,
  Data.Win.ADODB;

type
  Tfropban = class(TForm)
    Notas: TLabel;
    ednotas: TMemo;
    btncontinuar: TBitBtn;
    BitBtn2: TBitBtn;
    spchaban: TADOStoredProc;
    procedure btncontinuarClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }

    remitente, destinatario, operador, tipo:integer;
    function checaban:boolean;
  end;



implementation

{$R *.dfm}

procedure Tfropban.btncontinuarClick(Sender: TObject);
begin
  modalresult:=mrok;
end;


function Tfropban.checaban:boolean;
begin
if tipo=1 then
     begin
      spchaban.Parameters.ParamByName('@operador').Value:=operador;
      spchaban.Parameters.ParamByName('@origen').Value:=remitente;
      spchaban.Parameters.ParamByName('@destino').Value:=destinatario;
      spchaban.Parameters.ParamByName('@tipo').Value:=tipo;
      spchaban.ExecProc;
      if spchaban.Parameters.ParamByName('@return_value').Value =1 then
      begin
        ednotas.Lines.Add('No puede enviar al operador a colocar la caja esta bloqueado con el remitente');
         btncontinuar.Enabled:=false;
         result:=true;
      end
      else
      if spchaban.Parameters.ParamByName('@return_value').Value=2 then
      begin
         ednotas.Lines.Add('Operador no puede entrar al destinatario, solo puede colocar la caja pero no hacer al flete directo al destino');
         result:=true;
      end
      else
      if spchaban.Parameters.ParamByName('@return_value').Value=3 then
      begin
        ednotas.Lines.Add('Operador no puede entrar  al destinatario, solo puede colocar la caja pero no hacer al flete directo al destino');
        btncontinuar.Enabled:=false;
        result:=true;
      end
      else
        result:=false;
     end;
   if tipo=2 then
     begin
       spchaban.Parameters.ParamByName('@operador').Value:=operador;
       spchaban.Parameters.ParamByName('@origen').Value:=remitente;
       spchaban.Parameters.ParamByName('@destino').Value:=destinatario;
       spchaban.Parameters.ParamByName('@tipo').Value:=tipo;
       spchaban.ExecProc;
       if (spchaban.Parameters.ParamByName('@return_value').Value =2) or (spchaban.Parameters.ParamByName('@return_value').Value =3) then
      begin
         ednotas.Lines.Add('Operador no puede entrar al destinatario, solo puede colocar la caja pero no hacer al flete directo al destino');
         btncontinuar.Enabled:=false;
         result:=true;
      end
      else
        result:=false;

     end;
    if tipo=3 then
     begin
       spchaban.Parameters.ParamByName('@operador').Value:=operador;
       spchaban.Parameters.ParamByName('@origen').Value:=remitente;
       spchaban.Parameters.ParamByName('@destino').Value:=destinatario;
       spchaban.Parameters.ParamByName('@tipo').Value:=tipo;
       spchaban.ExecProc;
       if spchaban.Parameters.ParamByName('@return_value').Value=1 then
      begin
        ednotas.Lines.Add('No puede enviar al operador a colocar la caja esta bloqueado con el remitente');
         btncontinuar.Enabled:=false;
         result:=true;
      end
      else
      if spchaban.Parameters.ParamByName('@return_value').Value=2 then
      begin
         ednotas.Lines.Add('Operador no puede entrar al destinatario, solo puede colocar la caja pero no hacer al flete directo al destino');
         btncontinuar.Enabled:=false;
         result:=true;
      end
      else
      if spchaban.Parameters.ParamByName('@return_value').Value=3 then
      begin
        ednotas.Lines.Add('Operador no puede entrar  al destinatario, solo puede colocar la caja pero no hacer al flete directo al destino');
        btncontinuar.Enabled:=false;
        result:=true;
      end
      else
       result:=false;
    end;

end;

procedure Tfropban.BitBtn2Click(Sender: TObject);
begin
   modalresult:=mrcancel;
end;

end.
