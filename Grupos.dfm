object frMGrupos: TfrMGrupos
  Left = 44
  Top = 369
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Propiedades de Grupos'
  ClientHeight = 191
  ClientWidth = 347
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 14
    Top = 24
    Width = 37
    Height = 13
    Caption = 'Nombre'
  end
  object Label2: TLabel
    Left = 14
    Top = 62
    Width = 56
    Height = 13
    Caption = 'Descripci'#243'n'
  end
  object edNombre: TEdit
    Left = 80
    Top = 20
    Width = 153
    Height = 21
    MaxLength = 80
    TabOrder = 0
  end
  object edDescrip: TEdit
    Left = 80
    Top = 58
    Width = 257
    Height = 21
    MaxLength = 150
    TabOrder = 1
  end
  object btnAceptar: TBitBtn
    Left = 66
    Top = 145
    Width = 75
    Height = 25
    Caption = '&Aceptar'
    TabOrder = 3
    OnClick = btnAceptarClick
  end
  object btnCancelar: TBitBtn
    Left = 202
    Top = 145
    Width = 75
    Height = 25
    Caption = '&Cancelar'
    TabOrder = 4
    OnClick = btnCancelarClick
  end
  object chActivo: TCheckBox
    Left = 14
    Top = 104
    Width = 97
    Height = 17
    Caption = 'Activo'
    TabOrder = 2
  end
end
