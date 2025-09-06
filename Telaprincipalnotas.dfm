object TfrmTelaprincipalNotas: TTfrmTelaprincipalNotas
  Left = 0
  Top = 0
  Caption = 'Calculadora de M'#233'dia'
  ClientHeight = 499
  ClientWidth = 372
  Color = clSilver
  DockSite = True
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Arial Black'
  Font.Style = [fsBold]
  KeyPreview = True
  Position = poScreenCenter
  OnCreate = FormCreate
  OnKeyPress = FormKeyPress
  TextHeight = 17
  object lblcabeçalho: TLabel
    Left = 0
    Top = -2
    Width = 368
    Height = 66
    Alignment = taCenter
    AutoSize = False
    Caption = 'Calculadora de M'#233'dia'
    Font.Charset = ANSI_CHARSET
    Font.Color = clBtnText
    Font.Height = -24
    Font.Name = 'Cooper Black'
    Font.Style = []
    ParentFont = False
    Transparent = True
    Layout = tlCenter
  end
  object lblNotaUm: TLabel
    Left = 8
    Top = 106
    Width = 75
    Height = 15
    Caption = 'Primeira nota'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lblNotaDois: TLabel
    Left = 11
    Top = 156
    Width = 76
    Height = 15
    Caption = 'Segunda nota'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lblNotaTres: TLabel
    Left = 8
    Top = 206
    Width = 75
    Height = 15
    Caption = 'Terceira Nota'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lblNomeAluno: TLabel
    Left = 3
    Top = 73
    Width = 87
    Height = 15
    Caption = 'Nome do aluno:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lblResult: TLabel
    Left = 8
    Top = 394
    Width = 356
    Height = 97
    Alignment = taCenter
    BiDiMode = bdLeftToRight
    Color = clBackground
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -21
    Font.Name = 'Arial Black'
    Font.Style = [fsBold]
    ParentBiDiMode = False
    ParentColor = False
    ParentFont = False
    Layout = tlCenter
  end
  object lblResultadoMedia: TLabel
    Left = 12
    Top = 340
    Width = 65
    Height = 17
    Caption = 'Resultado'
    Font.Charset = ANSI_CHARSET
    Font.Color = clDarkgreen
    Font.Height = -12
    Font.Name = 'Arial Black'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object edtNota1: TEdit
    Left = 18
    Top = 127
    Width = 49
    Height = 25
    TabOrder = 1
  end
  object edtNota2: TEdit
    Left = 18
    Top = 173
    Width = 49
    Height = 25
    TabOrder = 2
  end
  object btnCalcular: TButton
    Left = 12
    Top = 287
    Width = 79
    Height = 25
    Caption = 'Calcular'
    Font.Charset = ANSI_CHARSET
    Font.Color = clGray
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 4
    OnClick = btnCalcularClick
  end
  object edtNomeAluno: TEdit
    Left = 94
    Top = 70
    Width = 275
    Height = 25
    TabOrder = 0
  end
  object edtResultado: TEdit
    Left = 18
    Top = 358
    Width = 49
    Height = 25
    Enabled = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clDarkorange
    Font.Height = -12
    Font.Name = 'Arial Black'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 5
  end
  object edtNota3: TEdit
    Left = 18
    Top = 227
    Width = 49
    Height = 25
    TabOrder = 3
  end
end
