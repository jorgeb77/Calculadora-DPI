object FCalculadoraDPI: TFCalculadoraDPI
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Calculadora de DPI'
  ClientHeight = 205
  ClientWidth = 340
  Color = clWhite
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  TextHeight = 17
  object LbTitulo: TLabel
    Left = 0
    Top = 12
    Width = 340
    Height = 22
    Alignment = taCenter
    AutoSize = False
    Caption = 'Calculadora de DPI'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    StyleName = 'Windows'
  end
  object Bevel1: TBevel
    Left = 8
    Top = 44
    Width = 324
    Height = 2
    Shape = bsTopLine
  end
  object LbEscala: TLabel
    Left = 20
    Top = 58
    Width = 138
    Height = 17
    Caption = 'Escala de Windows (%):'
  end
  object Bevel2: TBevel
    Left = 8
    Top = 116
    Width = 324
    Height = 2
    Shape = bsTopLine
  end
  object LbResultado: TLabel
    Left = 0
    Top = 128
    Width = 340
    Height = 34
    Alignment = taCenter
    AutoSize = False
    Caption = '--- DPI'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -24
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object LbFormula: TLabel
    Left = 0
    Top = 170
    Width = 340
    Height = 20
    Alignment = taCenter
    AutoSize = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clGray
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object EdEscala: TEdit
    Left = 20
    Top = 80
    Width = 80
    Height = 25
    Alignment = taRightJustify
    TabOrder = 0
    Text = '150'
    OnKeyPress = EdEscalaKeyPress
  end
  object BtCalcular: TButton
    Left = 112
    Top = 79
    Width = 108
    Height = 27
    Caption = 'Calcular'
    Default = True
    TabOrder = 1
    OnClick = BtCalcularClick
  end
end
