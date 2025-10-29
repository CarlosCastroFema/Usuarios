object frMUsers: TfrMUsers
  Left = 543
  Top = 89
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Propiedades del Usuario'
  ClientHeight = 479
  ClientWidth = 590
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 120
  TextHeight = 16
  object Label1: TLabel
    Left = 4
    Top = 41
    Width = 33
    Height = 16
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Caption = 'Login'
  end
  object Label2: TLabel
    Left = 4
    Top = 74
    Width = 49
    Height = 16
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Caption = 'Nombre'
  end
  object Label3: TLabel
    Left = 4
    Top = 139
    Width = 60
    Height = 16
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Caption = 'Password'
  end
  object Label4: TLabel
    Left = 4
    Top = 171
    Width = 116
    Height = 16
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    BiDiMode = bdRightToLeft
    Caption = 'Confirme Password'
    ParentBiDiMode = False
  end
  object Label5: TLabel
    Left = 4
    Top = 107
    Width = 72
    Height = 16
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Caption = 'Descripcion'
  end
  object Label6: TLabel
    Left = 4
    Top = 12
    Width = 37
    Height = 16
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Caption = 'Grupo'
  end
  object Label7: TLabel
    Left = 4
    Top = 319
    Width = 41
    Height = 16
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    BiDiMode = bdRightToLeft
    Caption = 'Oficina'
    ParentBiDiMode = False
  end
  object Label8: TLabel
    Left = 327
    Top = 388
    Width = 57
    Height = 16
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    BiDiMode = bdRightToLeft
    Caption = 'T. Puesto'
    ParentBiDiMode = False
  end
  object Label9: TLabel
    Left = 4
    Top = 287
    Width = 55
    Height = 16
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    BiDiMode = bdRightToLeft
    Caption = 'Empresa'
    ParentBiDiMode = False
  end
  object Label10: TLabel
    Left = 4
    Top = 202
    Width = 115
    Height = 16
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Caption = 'No. Empleado Carr'
  end
  object Label11: TLabel
    Left = 4
    Top = 231
    Width = 140
    Height = 16
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Caption = 'No. Empleado Transfer'
  end
  object Label12: TLabel
    Left = 4
    Top = 259
    Width = 34
    Height = 16
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Caption = 'Email'
  end
  object Label13: TLabel
    Left = 344
    Top = 144
    Width = 143
    Height = 16
    Caption = 'Fecha Vence Password'
  end
  object edLogin: TEdit
    Left = 147
    Top = 37
    Width = 149
    Height = 24
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    MaxLength = 10
    TabOrder = 1
  end
  object edNombre: TEdit
    Left = 147
    Top = 69
    Width = 407
    Height = 24
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    MaxLength = 80
    TabOrder = 2
  end
  object edPassword: TEdit
    Left = 147
    Top = 134
    Width = 149
    Height = 24
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    MaxLength = 10
    PasswordChar = '*'
    TabOrder = 4
  end
  object edRPassword: TEdit
    Left = 147
    Top = 166
    Width = 149
    Height = 24
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    MaxLength = 10
    PasswordChar = '*'
    TabOrder = 5
  end
  object edDescrip: TEdit
    Left = 147
    Top = 101
    Width = 296
    Height = 24
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    MaxLength = 150
    TabOrder = 3
  end
  object btnGrupos: TBitBtn
    Left = 172
    Top = 414
    Width = 80
    Height = 41
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Caption = '&Grupos'
    TabOrder = 17
  end
  object btnAceptar: TBitBtn
    Left = 473
    Top = 6
    Width = 80
    Height = 31
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Caption = '&Aceptar'
    TabOrder = 21
    OnClick = btnAceptarClick
  end
  object btnCancelar: TBitBtn
    Left = 473
    Top = 38
    Width = 80
    Height = 31
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Caption = '&Cancelar'
    TabOrder = 22
    OnClick = btnCancelarClick
  end
  object btnHorario: TBitBtn
    Left = 287
    Top = 414
    Width = 80
    Height = 41
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Caption = '&Horario'
    TabOrder = 18
  end
  object btnHosts: TBitBtn
    Left = 394
    Top = 415
    Width = 80
    Height = 40
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Caption = 'H&osts'
    TabOrder = 19
  end
  object btnCuenta: TBitBtn
    Left = 490
    Top = 417
    Width = 80
    Height = 40
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Caption = 'C&uenta'
    TabOrder = 20
  end
  object chActiva: TCheckBox
    Left = 4
    Top = 356
    Width = 119
    Height = 20
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Caption = 'Cuenta Activa'
    TabOrder = 12
  end
  object chExpira: TCheckBox
    Left = 4
    Top = 385
    Width = 160
    Height = 21
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Caption = 'Cuenta Nunca Expira'
    TabOrder = 14
  end
  object cbGrupo: TDBLookupComboBox
    Left = 147
    Top = 7
    Width = 286
    Height = 24
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    KeyField = 'grupoid'
    ListField = 'nombre'
    ListSource = dsGrupos
    TabOrder = 0
  end
  object cboficina: TDBLookupComboBox
    Left = 147
    Top = 314
    Width = 286
    Height = 24
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    KeyField = 'numero'
    ListField = 'Descripcion'
    ListSource = dsterminal
    TabOrder = 11
  end
  object chfiltrof: TCheckBox
    Left = 207
    Top = 356
    Width = 160
    Height = 20
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Caption = 'Filtro Ofna'
    TabOrder = 13
  end
  object chkmaster: TCheckBox
    Left = 207
    Top = 385
    Width = 108
    Height = 21
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Caption = 'Master'
    TabOrder = 15
  end
  object edtpuesto: TEdfm
    Left = 404
    Top = 383
    Width = 70
    Height = 24
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    TabOrder = 16
    TextHint = True
    ColorOnFocus = clWindow
    ColorOnNotFocus = clWindow
    FontColorOnFocus = clWindowText
    FontColorOnNotFocus = clWindowText
    FontColorOnOverWrite = clWindowText
    EditType = etInteger
    EditKeyByTab = #9
    EditAlign = etAlignNone
    EditLengthAlign = 0
    EditPrecision = 0
    ValueInteger = 0
    ValueDate = 40003.000000000000000000
    ValueTime = 0.573621828703703700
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
  object cbempresa: TDBLookupComboBox
    Left = 147
    Top = 282
    Width = 286
    Height = 24
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    KeyField = 'numero'
    ListField = 'nombre'
    ListSource = dsempresa
    TabOrder = 10
  end
  object edemail: TEdit
    Left = 147
    Top = 255
    Width = 255
    Height = 24
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    TabOrder = 9
  end
  object edempleado: TEdfm
    Left = 147
    Top = 198
    Width = 70
    Height = 24
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    TabOrder = 7
    TextHint = True
    ColorOnFocus = clWindow
    ColorOnNotFocus = clWindow
    FontColorOnFocus = clWindowText
    FontColorOnNotFocus = clWindowText
    FontColorOnOverWrite = clWindowText
    EditType = etInteger
    EditKeyByTab = #9
    EditAlign = etAlignNone
    EditLengthAlign = 0
    EditPrecision = 0
    ValueInteger = 0
    ValueDate = 40003.000000000000000000
    ValueTime = 0.573621828703703700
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
  object edempleadot: TEdfm
    Left = 147
    Top = 226
    Width = 70
    Height = 24
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    TabOrder = 8
    TextHint = True
    ColorOnFocus = clWindow
    ColorOnNotFocus = clWindow
    FontColorOnFocus = clWindowText
    FontColorOnNotFocus = clWindowText
    FontColorOnOverWrite = clWindowText
    EditType = etInteger
    EditKeyByTab = #9
    EditAlign = etAlignNone
    EditLengthAlign = 0
    EditPrecision = 0
    ValueInteger = 0
    ValueDate = 40003.000000000000000000
    ValueTime = 0.573621828703703700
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
  object edfvencep: TEdfm
    Left = 344
    Top = 166
    Width = 121
    Height = 24
    TabOrder = 6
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
    ValueDate = 44657.000000000000000000
    ValueTime = 0.447068425925925900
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
  object btnClonarDerechos: TButton
    Left = 27
    Top = 413
    Width = 117
    Height = 41
    Caption = 'Clonar Derechos'
    TabOrder = 23
    OnClick = btnClonarDerechosClick
  end
  object dsGrupos: TDataSource
    DataSet = qrgrupos
    Left = 336
    Top = 16
  end
  object dsterminal: TDataSource
    DataSet = qroficinas
    Left = 496
    Top = 96
  end
  object dsempresa: TDataSource
    DataSet = qrempresa
    Left = 440
    Top = 88
  end
  object qrgrupos: TFDQuery
    Connection = DmFemalog.Fematrack2
    SQL.Strings = (
      'select * from grupos')
    Left = 552
    Top = 120
  end
  object qrempresa: TFDQuery
    Connection = DmFemalog.Fematrack2
    SQL.Strings = (
      'select * from empresa')
    Left = 520
    Top = 280
  end
  object qroficinas: TFDQuery
    MasterSource = dsempresa
    MasterFields = 'numero'
    Connection = DmFemalog.Fematrack2
    SQL.Strings = (
      'select * from terminal where empresa=:numero')
    Left = 472
    Top = 328
    ParamData = <
      item
        Name = 'NUMERO'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object qrusers: TFDQuery
    Connection = DmFemalog.Fematrack2
    SQL.Strings = (
      'select * from usuarios where userid=:userid')
    Left = 408
    Top = 224
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
end
