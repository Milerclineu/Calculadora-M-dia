unit Telaprincipalnotas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  TTfrmTelaprincipalNotas = class(TForm)
    lblcabeçalho: TLabel;
    lblNomeAluno: TLabel;
    edtNomeAluno: TEdit;
    edtNota1: TEdit;
    edtNota2: TEdit;
    edtNota3: TEdit;
    lblNotaUm: TLabel;
    lblNotaDois: TLabel;
    lblNotaTres: TLabel;
    btnCalcular: TButton;
    lblResult: TLabel;
    lblResultadoMedia: TLabel;
    edtResultado: TEdit;
    procedure btnCalcularClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
  private
    function ValidarNota(Edit: TEdit; const NomeCampo: string; out Valor: Double): Boolean;
  public
  end;

var
  TfrmTelaprincipalNotas: TTfrmTelaprincipalNotas;

implementation

{$R *.dfm}

procedure TTfrmTelaprincipalNotas.FormCreate(Sender: TObject);
begin
  KeyPreview := True;
end;

function TTfrmTelaprincipalNotas.ValidarNota(Edit: TEdit; const NomeCampo: string; out Valor: Double): Boolean;
begin
  Result := False;

  if Trim(Edit.Text) = '' then
  begin
    ShowMessage(NomeCampo + ' não pode ficar em branco.');
    Edit.SetFocus;
    Exit;
  end;

  if Pos('.', Edit.Text) > 0 then
    Edit.Text := StringReplace(Edit.Text, '.', ',', [rfReplaceAll]);

  if not TryStrToFloat(Edit.Text, Valor) then
  begin
    ShowMessage(NomeCampo + ' deve ser um número válido.');
    Edit.SetFocus;
    Exit;
  end;

  if (Valor < 0) or (Valor > 10) then
  begin
    ShowMessage(NomeCampo + ' deve estar entre 0 e 10.');
    Edit.SetFocus;
    Exit;
  end;

  Result := True;
end;

procedure TTfrmTelaprincipalNotas.btnCalcularClick(Sender: TObject);
var
  Nota1, Nota2, Nota3, Media: Double;
begin
  if not ValidarNota(edtNota1, 'Primeira nota', Nota1) then Exit;
  if not ValidarNota(edtNota2, 'Segunda nota', Nota2) then Exit;
  if not ValidarNota(edtNota3, 'Terceira nota', Nota3) then Exit;

  Media := (Nota1 + Nota2 + Nota3) / 3;
  edtResultado.Text := FormatFloat('0.00', Media);

  if Media >= 7 then
  begin
    lblResult.Font.Color  := clGreen;
    lblResult.Caption := edtNomeAluno.Text + ' está Aprovado(A)';
  end
  else if Media >= 5.0 then
  begin
    lblResult.Font.Color  := clWebDarkgoldenrod;
    lblResult.Caption := edtNomeAluno.Text + ' está em Recuperação';
  end
  else
  begin
    lblResult.Font.Color  := clRed;
    lblResult.Caption := edtNomeAluno.Text + ' está Reprovado(A)';
  end;
end;

procedure TTfrmTelaprincipalNotas.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    Key := #0;
    SelectNext(ActiveControl, True, True);
  end;
end;

end.

