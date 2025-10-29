object frProp: TfrProp
  Left = 339
  Top = 175
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Propiedades de los Campos'
  ClientHeight = 475
  ClientWidth = 560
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
    Left = 16
    Top = 150
    Width = 39
    Height = 13
    Caption = 'Campo'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label2: TLabel
    Left = 91
    Top = 150
    Width = 57
    Height = 13
    Caption = 'Tipo Dato'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label3: TLabel
    Left = 164
    Top = 150
    Width = 43
    Height = 13
    Caption = 'P. Nulo'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label4: TLabel
    Left = 223
    Top = 150
    Width = 78
    Height = 13
    Caption = 'Mensaje Nulo'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label5: TLabel
    Left = 353
    Top = 150
    Width = 40
    Height = 13
    Caption = 'Buscar'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label6: TLabel
    Left = 408
    Top = 150
    Width = 76
    Height = 13
    Caption = 'Tabla Buscar'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object DBCtrlGrid1: TDBCtrlGrid
    Left = 8
    Top = 169
    Width = 546
    Height = 260
    AllowDelete = False
    AllowInsert = False
    DataSource = dsCAmpos
    PanelHeight = 26
    PanelWidth = 529
    TabOrder = 0
    RowCount = 10
    object DBText1: TDBText
      Left = 8
      Top = 5
      Width = 74
      Height = 17
      DataField = 'Nombre'
      DataSource = dsCAmpos
    end
    object DBText2: TDBText
      Left = 88
      Top = 5
      Width = 65
      Height = 17
      DataField = 'tipod'
      DataSource = dsCAmpos
    end
    object DBCheckBox1: TDBCheckBox
      Left = 170
      Top = 5
      Width = 17
      Height = 17
      DataField = 'isnullable'
      DataSource = dsCAmpos
      TabOrder = 0
      ValueChecked = '0'
      ValueUnchecked = '1'
    end
    object DBEdit1: TDBEdit
      Left = 214
      Top = 3
      Width = 121
      Height = 21
      DataField = 'NullMessage'
      DataSource = dsCAmpos
      TabOrder = 1
    end
    object DBEdit2: TDBEdit
      Left = 400
      Top = 3
      Width = 121
      Height = 21
      DataField = 'Tablabuscar'
      DataSource = dsCAmpos
      TabOrder = 2
    end
    object DBCheckBox2: TDBCheckBox
      Left = 356
      Top = 5
      Width = 25
      Height = 17
      DataField = 'Buscar'
      DataSource = dsCAmpos
      TabOrder = 3
      ValueChecked = '0'
      ValueUnchecked = '1'
    end
  end
  object DBGrid1: TDBGrid
    Left = 24
    Top = 32
    Width = 505
    Height = 105
    DataSource = dsTablas
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
    ReadOnly = True
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnExit = DBGrid1Exit
    OnKeyDown = DBGrid1KeyDown
    Columns = <
      item
        Expanded = False
        FieldName = 'Nombre'
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -13
        Title.Font.Name = 'MS Sans Serif'
        Title.Font.Style = [fsBold]
        Width = 223
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Tablaid'
        Title.Caption = 'TablaID'
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -13
        Title.Font.Name = 'MS Sans Serif'
        Title.Font.Style = [fsBold]
        Width = 104
        Visible = True
      end>
  end
  object btnAceptar: TBitBtn
    Left = 134
    Top = 440
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    TabOrder = 2
    OnClick = btnAceptarClick
  end
  object btnCancelar: TBitBtn
    Left = 350
    Top = 440
    Width = 75
    Height = 25
    Caption = 'Cancelar'
    TabOrder = 3
    OnClick = btnCancelarClick
  end
  object dsTablas: TDataSource
    DataSet = qrtablas
    Left = 144
    Top = 96
  end
  object dsCAmpos: TDataSource
    DataSet = qrcampos
    Left = 136
    Top = 225
  end
  object qrtablas: TFDQuery
    Connection = DmFemalog.Fematrack2
    SQL.Strings = (
      ' select * from FmTablas order by nombre')
    Left = 400
    Top = 72
  end
  object qrcampos: TFDQuery
    MasterSource = dsTablas
    MasterFields = 'Tablaid'
    Connection = DmFemalog.Fematrack2
    FetchOptions.AssignedValues = [evCache]
    SQL.Strings = (
      #9' select f.*, s.name as tipod from fmCampos f, sys.systypes s'
      #9#9' where  f.tipo=s.xtype and  f.Tablaid=:Tablaid')
    Left = 232
    Top = 272
    ParamData = <
      item
        Name = 'TABLAID'
        DataType = ftAutoInc
        ParamType = ptInput
        Value = 348
      end>
  end
end
