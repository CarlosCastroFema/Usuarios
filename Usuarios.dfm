object frUsrManager: TfrUsrManager
  Left = 372
  Top = 206
  Caption = 'Administrador de Usuarios FEMA LOG'
  ClientHeight = 559
  ClientWidth = 856
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = mnUsuarios
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 0
    Top = 153
    Width = 856
    Height = 9
    Cursor = crVSplit
    Align = alTop
    Color = clInactiveCaption
    ParentColor = False
    ExplicitLeft = -8
    ExplicitTop = 176
    ExplicitWidth = 570
  end
  object dggrupos: TcxGrid
    Left = 0
    Top = 0
    Width = 856
    Height = 153
    Align = alTop
    TabOrder = 0
    OnEnter = dgGruposEnter
    OnExit = dgGruposExit
    object dggruposDBTableView1: TcxGridDBTableView
      OnDblClick = Propiedades1Click
      OnKeyDown = dggruposDBTableView1KeyDown
      OnKeyPress = dggruposDBTableView1KeyPress
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsGrupos
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.CellSelect = False
      OptionsSelection.HideFocusRectOnExit = False
      OptionsSelection.UnselectFocusedRecordOnExit = False
      OptionsView.FocusRect = False
      object dggruposDBTableView1grupoid: TcxGridDBColumn
        Caption = 'Grupo id'
        DataBinding.FieldName = 'grupoid'
        DataBinding.IsNullValueType = True
      end
      object dggruposDBTableView1Nombre: TcxGridDBColumn
        DataBinding.FieldName = 'Nombre'
        DataBinding.IsNullValueType = True
        Width = 200
      end
      object dggruposDBTableView1Descripcion: TcxGridDBColumn
        DataBinding.FieldName = 'Descripcion'
        DataBinding.IsNullValueType = True
        Width = 300
      end
      object dggruposDBTableView1Activo: TcxGridDBColumn
        DataBinding.FieldName = 'Activo'
        DataBinding.IsNullValueType = True
        Width = 38
      end
    end
    object dggruposLevel1: TcxGridLevel
      GridView = dggruposDBTableView1
    end
  end
  object dgusuarios: TcxGrid
    Left = 0
    Top = 162
    Width = 856
    Height = 397
    Align = alClient
    TabOrder = 1
    OnEnter = dgUsuariosEnter
    OnExit = dgUsuariosExit
    ExplicitTop = 168
    object dgusuariosDBTableView1: TcxGridDBTableView
      OnDblClick = Propiedades1Click
      OnKeyDown = dgusuariosDBTableView1KeyDown
      OnKeyPress = dgusuariosDBTableView1KeyPress
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsUsuarios
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.CellSelect = False
      OptionsSelection.HideFocusRectOnExit = False
      OptionsSelection.UnselectFocusedRecordOnExit = False
      OptionsView.FocusRect = False
      object dgusuariosDBTableView1Userid: TcxGridDBColumn
        DataBinding.FieldName = 'Userid'
        DataBinding.IsNullValueType = True
      end
      object dgusuariosDBTableView1Grupoid: TcxGridDBColumn
        Caption = 'Grupo'
        DataBinding.FieldName = 'ngrupo'
        DataBinding.IsNullValueType = True
        Width = 100
      end
      object dgusuariosDBTableView1Login: TcxGridDBColumn
        DataBinding.FieldName = 'Login'
        DataBinding.IsNullValueType = True
      end
      object dgusuariosDBTableView1Column1: TcxGridDBColumn
        DataBinding.FieldName = 'Activa'
        DataBinding.IsNullValueType = True
        Width = 38
      end
      object dgusuariosDBTableView1Nombre: TcxGridDBColumn
        DataBinding.FieldName = 'Nombre'
        DataBinding.IsNullValueType = True
        Width = 200
      end
      object dgusuariosDBTableView1Descripcion: TcxGridDBColumn
        DataBinding.FieldName = 'Descripcion'
        DataBinding.IsNullValueType = True
        Width = 250
      end
      object dgusuariosDBTableView1Oficina: TcxGridDBColumn
        DataBinding.FieldName = 'Oficina'
        DataBinding.IsNullValueType = True
      end
      object dgusuariosDBTableView1blmaster: TcxGridDBColumn
        Caption = 'Bloq Master '
        DataBinding.FieldName = 'blmaster'
        DataBinding.IsNullValueType = True
        Width = 70
      end
      object dgusuariosDBTableView1tpuesto: TcxGridDBColumn
        Caption = 'Tip. Puesto'
        DataBinding.FieldName = 'tpuesto'
        DataBinding.IsNullValueType = True
      end
      object dgusuariosDBTableView1FechaVpassword: TcxGridDBColumn
        DataBinding.FieldName = 'FechaVpassword'
        DataBinding.IsNullValueType = True
      end
    end
    object dgusuariosLevel1: TcxGridLevel
      GridView = dgusuariosDBTableView1
    end
  end
  object mnUsuarios: TMainMenu
    Left = 464
    Top = 80
    object Usuarios1: TMenuItem
      Caption = 'Usuarios'
      object NuevoUsuario1: TMenuItem
        Caption = 'Nuevo Usuario'
        OnClick = NuevoUsuario1Click
      end
      object NuevoGrupo1: TMenuItem
        Caption = 'Nuevo Grupo'
        OnClick = NuevoGrupo1Click
      end
      object Propiedades1: TMenuItem
        Caption = 'Propiedades'
        OnClick = Propiedades1Click
      end
      object Borrar1: TMenuItem
        Caption = 'Borrar'
      end
      object Salir1: TMenuItem
        Caption = 'Salir'
        OnClick = Salir1Click
      end
      object PublicaUpgrade1: TMenuItem
        Caption = 'Publica Upgrade'
        OnClick = PublicaUpgrade1Click
      end
    end
    object Ver1: TMenuItem
      Caption = 'Ver'
      object OrdenarporNombre1: TMenuItem
        Caption = 'Ordenar por Nombre'
      end
      object OrdenarporLogin1: TMenuItem
        Caption = 'Ordenar por Login'
      end
    end
    object Politicas1: TMenuItem
      Caption = 'Politicas'
      object Derechos1: TMenuItem
        Caption = 'Derechos'
        OnClick = Derechos1Click
      end
      object ablasyCampos1: TMenuItem
        Caption = 'Tablas y Campos'
        OnClick = ablasyCampos1Click
      end
    end
    object Catalogo: TMenuItem
      Caption = 'Catalogos'
      object Modulos1: TMenuItem
        Caption = 'Modulos'
        OnClick = Modulos1Click
      end
      object PropiedadesCampos1: TMenuItem
        Caption = 'Propiedades Campos'
        OnClick = PropiedadesCampos1Click
      end
    end
  end
  object dsUsuarios: TDataSource
    DataSet = qrusuarios
    Left = 160
    Top = 208
  end
  object dsGrupos: TDataSource
    DataSet = qrgrupos
    Left = 280
    Top = 24
  end
  object zip: TKAZip
    IsZipFile = False
    SaveMethod = FastSave
    StoreRelativePath = True
    CompressionType = ctMaximum
    Active = False
    Left = 280
    Top = 248
  end
  object ftp: TIdFTP
    Host = '192.168.30.10'
    ConnectTimeout = 0
    Password = 'goldeneye'
    Username = 'oceron'
    NATKeepAlive.UseKeepAlive = False
    NATKeepAlive.IdleTimeMS = 0
    NATKeepAlive.IntervalMS = 0
    ProxySettings.ProxyType = fpcmNone
    ProxySettings.Port = 0
    Left = 384
    Top = 256
  end
  object Sesion: TADOStoredProc
    Connection = DmFemalog.fematrack
    ProcedureName = 'MnSession;1'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = Null
      end
      item
        Name = '@Session'
        Attributes = [paNullable]
        DataType = ftInteger
        Precision = 10
        Value = Null
      end
      item
        Name = '@Userid'
        Attributes = [paNullable]
        DataType = ftInteger
        Precision = 10
        Value = Null
      end
      item
        Name = '@fechainicio'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = Null
      end
      item
        Name = '@host'
        Attributes = [paNullable]
        DataType = ftString
        Size = 10
        Value = Null
      end
      item
        Name = '@iphost'
        Attributes = [paNullable]
        DataType = ftString
        Size = 50
        Value = Null
      end
      item
        Name = '@fechafin'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = Null
      end
      item
        Name = '@Todo'
        Attributes = [paNullable]
        DataType = ftInteger
        Precision = 10
        Value = Null
      end>
    Left = 200
    Top = 88
  end
  object qrgrupos: TFDQuery
    CachedUpdates = True
    Connection = DmFemalog.Fematrack2
    SQL.Strings = (
      'select * from grupos')
    Left = 136
    Top = 56
  end
  object qrusuarios: TFDQuery
    MasterFields = 'grupoid'
    Connection = DmFemalog.Fematrack2
    FetchOptions.AssignedValues = [evCache]
    FetchOptions.Cache = [fiBlobs, fiMeta]
    SQL.Strings = (
      'select u.*, g.nombre as ngrupo from usuarios u, grupos g '
      ' where u.grupoid=g.grupoid'
      ' order by u.userid')
    Left = 176
    Top = 304
  end
end
