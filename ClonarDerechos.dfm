object frClonarDerechos: TfrClonarDerechos
  Left = 0
  Top = 0
  Caption = 'Clonar Derechos'
  ClientHeight = 458
  ClientWidth = 608
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  DesignSize = (
    608
    458)
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 8
    Top = 19
    Width = 108
    Height = 13
    Caption = 'Usuario Seleccionado: '
  end
  object cxGrid1: TcxGrid
    Left = 24
    Top = 64
    Width = 561
    Height = 377
    Anchors = [akLeft, akTop, akRight, akBottom]
    TabOrder = 0
    object cxGrid1DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnFocusedRecordChanged = cxGrid1DBTableView1FocusedRecordChanged
      DataController.DataSource = dsUsuarios
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.GroupByBox = False
      object cxGrid1DBTableView1IDUsuario: TcxGridDBColumn
        Caption = 'UserID'
        DataBinding.FieldName = 'userid'
        DataBinding.IsNullValueType = True
      end
      object cxGrid1DBTableView1Login: TcxGridDBColumn
        Caption = 'Login'
        DataBinding.FieldName = 'login'
        DataBinding.IsNullValueType = True
      end
      object cxGrid1DBTableView1NombreUsuario: TcxGridDBColumn
        Caption = 'Nombre'
        DataBinding.FieldName = 'nombre'
        DataBinding.IsNullValueType = True
      end
      object cxGrid1DBTableView1Grupo: TcxGridDBColumn
        Caption = 'Grupo'
        DataBinding.FieldName = 'grupo'
        DataBinding.IsNullValueType = True
      end
      object cxGrid1DBTableView1Descripcion: TcxGridDBColumn
        DataBinding.FieldName = 'Descripcion'
        DataBinding.IsNullValueType = True
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object txtNombre: TEdit
    Left = 122
    Top = 16
    Width = 255
    Height = 21
    TabOrder = 1
  end
  object btnClonar: TButton
    Left = 424
    Top = 8
    Width = 75
    Height = 25
    Caption = 'Clonar'
    TabOrder = 2
    OnClick = btnClonarClick
  end
  object dsUsuarios: TDataSource
    DataSet = qrUsuarios
    Left = 120
    Top = 256
  end
  object qrUsuarios: TFDQuery
    CachedUpdates = True
    Connection = DmFemalog.Fematrack2
    SQL.Strings = (
      ''
      
        ' select u.userid, login,u.nombre,g.Descripcion as grupo,u.Descri' +
        'pcion'
      ' from Usuarios u inner join Grupos g on g.grupoid = u.grupoid'
      '')
    Left = 200
    Top = 264
  end
  object spClonarDerechos: TADOStoredProc
    Connection = DmFemalog.fematrack
    ProcedureName = 'spClonarDerechos'
    Parameters = <
      item
        Name = '@userNuevo'
        DataType = ftInteger
        Value = Null
      end
      item
        Name = '@userCopiar'
        DataType = ftInteger
        Value = Null
      end>
    Left = 528
    Top = 8
  end
end
