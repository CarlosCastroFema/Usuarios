object RangoFechat: TRangoFechat
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Capture el rango de Fechas'
  ClientHeight = 220
  ClientWidth = 260
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Verdana'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 120
  TextHeight = 16
  object Label1: TLabel
    Left = 50
    Top = 34
    Width = 83
    Height = 16
    Caption = 'Fecha Inicial'
  end
  object Label2: TLabel
    Left = 50
    Top = 85
    Width = 75
    Height = 16
    Caption = 'Fecha Final'
  end
  object edfechaini: TEdfm
    Left = 105
    Top = 55
    Width = 104
    Height = 24
    TabOrder = 0
    TextHint = True
    ColorOnFocus = clWindow
    ColorOnNotFocus = clWindow
    FontColorOnFocus = clWindowText
    FontColorOnNotFocus = clWindowText
    FontColorOnOverWrite = clWindowText
    EditType = etDate
    EditKeyByTab = #9
    EditAlign = etAlignNone
    EditLengthAlign = 0
    EditPrecision = 0
    ValueInteger = 0
    ValueDate = 41333.000000000000000000
    ValueTime = 0.405481388888888900
    TimeSeconds = False
    FirstCharUpper = False
    FirstCharUpList = ' ('
    WidthOnFocus = 0
    ManualRange = False
    ManualMax = 1000.000000000000000000
    Nonulo = False
    PrimeroPC = False
    IndicePC = 0
  end
  object edfechafin: TEdfm
    Left = 105
    Top = 105
    Width = 104
    Height = 24
    TabOrder = 1
    TextHint = True
    ColorOnFocus = clWindow
    ColorOnNotFocus = clWindow
    FontColorOnFocus = clWindowText
    FontColorOnNotFocus = clWindowText
    FontColorOnOverWrite = clWindowText
    EditType = etDate
    EditKeyByTab = #9
    EditAlign = etAlignNone
    EditLengthAlign = 0
    EditPrecision = 0
    ValueInteger = 0
    ValueDate = 41333.000000000000000000
    ValueTime = 0.405519791666666700
    TimeSeconds = False
    FirstCharUpper = False
    FirstCharUpList = ' ('
    WidthOnFocus = 0
    ManualRange = False
    ManualMax = 1000.000000000000000000
    Nonulo = False
    PrimeroPC = False
    IndicePC = 0
  end
  object BitBtn1: TBitBtn
    Left = 41
    Top = 157
    Width = 74
    Height = 25
    Caption = 'Aceptar'
    DoubleBuffered = True
    ParentDoubleBuffered = False
    TabOrder = 2
    OnClick = BitBtn1Click
  end
  object BitBtn2: TBitBtn
    Left = 156
    Top = 157
    Width = 74
    Height = 25
    Caption = 'Cancelar'
    DoubleBuffered = True
    ParentDoubleBuffered = False
    TabOrder = 3
    OnClick = BitBtn2Click
  end
end
