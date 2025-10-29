program usrprog;

uses
  Forms,
  Usuarios in 'Usuarios.pas' {frUsrManager},
  ModuloDatos in 'ModuloDatos.pas' {DmFemalog: TDataModule},
  AMUsuarios in 'AMUsuarios.pas' {frMUsers},
  Grupos in 'Grupos.pas' {frMGrupos},
  Modulos in 'Modulos.pas' {frModulos},
  Buscar1 in 'Buscar1.pas' {frBuscar1},
  Derechos in 'Derechos.pas' {frDerechos},
  DerechosUsr in 'DerechosUsr.pas' {frDerechosUsr},
  TabCamp in 'TabCamp.pas' {frTabCam},
  Login in 'Login.pas' {PasswordDlg},
  Propcampos in 'Propcampos.pas' {frProp},
  tabcam2 in 'tabcam2.pas' {frtabcam2},
  ClonarDerechos in 'ClonarDerechos.pas' {frClonarDerechos};

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'Control de Usuarios y Seguridad Fematrack';
  Application.CreateForm(TDmFemalog, DmFemalog);
  Application.CreateForm(TfrUsrManager, frUsrManager);
  Application.CreateForm(TfrClonarDerechos, frClonarDerechos);
  Application.Run;
end.
