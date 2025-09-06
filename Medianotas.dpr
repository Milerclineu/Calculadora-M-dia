program Medianotas;

uses
  Vcl.Forms,
  Telaprincipalnotas in 'Telaprincipalnotas.pas' {TfrmTelaprincipalNotas};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TTfrmTelaprincipalNotas, TfrmTelaprincipalNotas);
  Application.Run;
end.
