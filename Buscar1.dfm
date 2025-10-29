object frBuscar1: TfrBuscar1
  Left = 485
  Top = 341
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Buscar'
  ClientHeight = 178
  ClientWidth = 265
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object lbDescribe: TLabel
    Left = 22
    Top = 26
    Width = 50
    Height = 13
    Caption = 'lbDescribe'
  end
  object edBusca: TEdit
    Left = 51
    Top = 46
    Width = 175
    Height = 21
    TabOrder = 0
  end
  object btnBuscar: TBitBtn
    Left = 40
    Top = 120
    Width = 75
    Height = 25
    Caption = '&Buscar'
    TabOrder = 1
    OnClick = btnBuscarClick
  end
  object btnSalir: TBitBtn
    Left = 168
    Top = 120
    Width = 75
    Height = 25
    Caption = '&Salir'
    TabOrder = 2
    OnClick = btnSalirClick
  end
  object dsBuscar: TDataSource
    Left = 168
    Top = 16
  end
end
