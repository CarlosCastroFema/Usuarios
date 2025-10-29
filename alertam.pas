unit alertam;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons;

type
  TfrAlerta = class(TForm)
    edmensaje: TMemo;
    btnSalir: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
    procedure mensaje(const mensa:string);
    procedure mensajel(const mensa:string);

  end;



implementation


{$R *.dfm}

procedure TfrAlerta.mensaje(const mensa:string);
begin
   edmensaje.Text:=mensa;
end;

procedure TfrAlerta.mensajel(const mensa:string);
begin
  edmensaje.lines.add(mensa);
end;
end.
