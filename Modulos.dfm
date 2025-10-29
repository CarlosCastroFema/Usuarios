object frModulos: TfrModulos
  Left = 324
  Top = 190
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Modulos del Sistema'
  ClientHeight = 367
  ClientWidth = 476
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
    Left = 31
    Top = 11
    Width = 37
    Height = 13
    Caption = 'Nombre'
  end
  object Label2: TLabel
    Left = 31
    Top = 45
    Width = 56
    Height = 13
    Caption = 'Descripci'#243'n'
  end
  object Label3: TLabel
    Left = 31
    Top = 79
    Width = 59
    Height = 13
    Caption = 'Tipo Modulo'
  end
  object edNombre: TEdit
    Left = 104
    Top = 8
    Width = 145
    Height = 21
    Enabled = False
    MaxLength = 80
    TabOrder = 0
  end
  object edDescrip: TEdit
    Left = 104
    Top = 41
    Width = 296
    Height = 21
    Enabled = False
    MaxLength = 150
    TabOrder = 1
  end
  object cbTipoModulo: TDBLookupComboBox
    Left = 104
    Top = 75
    Width = 145
    Height = 21
    Enabled = False
    KeyField = 'TipoMod'
    ListField = 'Nombre'
    ListSource = dstipomod
    TabOrder = 2
  end
  object dgModulos: TDBGrid
    Left = 8
    Top = 190
    Width = 457
    Height = 169
    DataSource = dsModulos
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 11
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = [fsBold]
    Columns = <
      item
        Expanded = False
        FieldName = 'moduloid'
        Title.Caption = 'Modulo Id'
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -13
        Title.Font.Name = 'MS Sans Serif'
        Title.Font.Style = [fsBold]
        Width = 76
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Nombre'
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -13
        Title.Font.Name = 'MS Sans Serif'
        Title.Font.Style = [fsBold]
        Width = 126
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Descripcion'
        Title.Caption = 'Descripci'#243'n'
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -13
        Title.Font.Name = 'MS Sans Serif'
        Title.Font.Style = [fsBold]
        Width = 225
        Visible = True
      end>
  end
  object btnAgregar: TBitBtn
    Left = 13
    Top = 137
    Width = 57
    Height = 25
    Caption = '&Agregar'
    TabOrder = 4
    OnClick = btnAgregarClick
  end
  object btnEditar: TBitBtn
    Left = 79
    Top = 137
    Width = 57
    Height = 25
    Caption = '&Editar'
    TabOrder = 5
    OnClick = btnEditarClick
  end
  object btnGrabar: TBitBtn
    Left = 145
    Top = 137
    Width = 57
    Height = 25
    Caption = '&Grabar'
    TabOrder = 6
    OnClick = btnGrabarClick
  end
  object btnBuscar: TBitBtn
    Left = 277
    Top = 137
    Width = 57
    Height = 25
    Caption = '&Buscar'
    TabOrder = 8
    OnClick = btnBuscarClick
  end
  object btnBorrar: TBitBtn
    Left = 343
    Top = 137
    Width = 57
    Height = 25
    Caption = 'B&orrar'
    TabOrder = 9
    OnClick = btnBorrarClick
  end
  object btnSalir: TBitBtn
    Left = 410
    Top = 137
    Width = 57
    Height = 25
    Caption = '&Salir'
    TabOrder = 10
    OnClick = btnSalirClick
  end
  object btnCancelar: TBitBtn
    Left = 211
    Top = 137
    Width = 57
    Height = 25
    Caption = '&Cancelar'
    TabOrder = 7
    OnClick = btnCancelarClick
  end
  object chbitacora: TCheckBox
    Left = 31
    Top = 106
    Width = 86
    Height = 17
    Alignment = taLeftJustify
    Caption = 'Bitacora'
    Enabled = False
    TabOrder = 3
  end
  object dstipomod: TDataSource
    DataSet = qrtipomod
    Left = 408
  end
  object dsModulos: TDataSource
    DataSet = qrmodulos
    Left = 360
    Top = 48
  end
  object qrtipomod: TFDQuery
    AfterOpen = qrTipoModAfterOpen
    Connection = DmFemalog.Fematrack2
    SQL.Strings = (
      ' select * from TipoModulo')
    Left = 304
  end
  object qrmodulos: TFDQuery
    AfterOpen = qrTipoModAfterOpen
    AfterScroll = qrModulosAfterScroll
    Connection = DmFemalog.Fematrack2
    SQL.Strings = (
      ' select * from modulos order by moduloid')
    Left = 296
    Top = 72
  end
end
