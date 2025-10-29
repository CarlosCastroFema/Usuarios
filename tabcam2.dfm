object frtabcam2: Tfrtabcam2
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Tablas y Campos sistema Grupos'
  ClientHeight = 587
  ClientWidth = 526
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Verdana'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label2: TLabel
    Left = 44
    Top = 146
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
  object Label3: TLabel
    Left = 243
    Top = 146
    Width = 44
    Height = 13
    Caption = 'Insertar'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label4: TLabel
    Left = 376
    Top = 146
    Width = 34
    Height = 13
    Caption = 'Editar'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label5: TLabel
    Left = 24
    Top = 9
    Width = 45
    Height = 13
    Caption = 'Nombre'
  end
  object btnAceptar: TBitBtn
    Left = 104
    Top = 544
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    TabOrder = 0
    OnClick = btnAceptarClick
  end
  object btnCancelar: TBitBtn
    Left = 320
    Top = 544
    Width = 75
    Height = 25
    Caption = 'Cancelar'
    TabOrder = 1
    OnClick = btnCancelarClick
  end
  object edNombre: TEdit
    Left = 72
    Top = 5
    Width = 199
    Height = 21
    Enabled = False
    TabOrder = 2
  end
  object cxGrid1: TcxGrid
    Left = 27
    Top = 32
    Width = 446
    Height = 177
    TabOrder = 3
    OnEnter = DBGrid1Exit
    OnExit = DBGrid1Exit
    object cxGrid1DBTableView1: TcxGridDBTableView
      OnKeyDown = DBGrid1KeyDown
      Navigator.Buttons.CustomButtons = <>
      DataController.DataSource = dsTablas
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.GroupByBox = False
      object cxGrid1DBTableView1Tablaid: TcxGridDBColumn
        DataBinding.FieldName = 'Tablaid'
      end
      object cxGrid1DBTableView1Nombre: TcxGridDBColumn
        DataBinding.FieldName = 'Nombre'
        Width = 190
      end
      object cxGrid1DBTableView1Descripcion: TcxGridDBColumn
        DataBinding.FieldName = 'Descripcion'
        Visible = False
      end
      object cxGrid1DBTableView1usuario: TcxGridDBColumn
        DataBinding.FieldName = 'usuario'
        Visible = False
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object cxGrid2: TcxGrid
    Left = 24
    Top = 235
    Width = 446
    Height = 289
    TabOrder = 4
    object cxGrid2DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      DataController.DataSource = dsdata
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      object cxGrid2DBTableView1userid: TcxGridDBColumn
        DataBinding.FieldName = 'userid'
        Visible = False
      end
      object cxGrid2DBTableView1tabla: TcxGridDBColumn
        DataBinding.FieldName = 'tabla'
        Visible = False
      end
      object cxGrid2DBTableView1campo: TcxGridDBColumn
        DataBinding.FieldName = 'campo'
        Visible = False
      end
      object cxGrid2DBTableView1Nombre: TcxGridDBColumn
        DataBinding.FieldName = 'Nombre'
        Options.Editing = False
        Width = 200
      end
      object cxGrid2DBTableView1insertar: TcxGridDBColumn
        Caption = 'Insertar'
        DataBinding.FieldName = 'insertar'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.DisplayGrayed = 'False'
        Properties.NullStyle = nssUnchecked
        Properties.ValueGrayed = 'False'
        Width = 84
      end
      object cxGrid2DBTableView1Modificar: TcxGridDBColumn
        DataBinding.FieldName = 'Modificar'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.DisplayGrayed = 'False'
        Properties.NullStyle = nssUnchecked
        Properties.ValueGrayed = 'False'
        Width = 94
      end
    end
    object cxGrid2Level1: TcxGridLevel
      GridView = cxGrid2DBTableView1
    end
  end
  object dsdata: TDataSource
    DataSet = drdata
    Left = 96
    Top = 246
  end
  object dsTablas: TDataSource
    DataSet = qrtablas
    Left = 176
    Top = 72
  end
  object qrtablas: TFDQuery
    Connection = DmFemalog.Fematrack2
    SQL.Strings = (
      ' select *, :user as usuario from FmTablas order by nombre')
    Left = 400
    Top = 72
    ParamData = <
      item
        Name = 'USER'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object drdata: TFDQuery
    MasterSource = dsTablas
    MasterFields = 'Tablaid;usuario'
    Connection = DmFemalog.Fematrack2
    FetchOptions.AssignedValues = [evCache]
    UpdateObject = FDUpdateSQL1
    SQL.Strings = (
      
        '   select :usuario as userid, f.Tablaid as tabla, f.Campoid as c' +
        'ampo, f.Nombre, d.insertar, d.Modificar '
      
        #9#9' from fmCampos f left outer join drData d on f.Campoid=d.campo' +
        '  and f.Tablaid=:tablaid  and  d.grupo=1 and  d.userid=:usuario'
      '                                where f.tablaid=:tablaid'
      #9#9' order by f.Campoid')
    Left = 344
    Top = 280
    ParamData = <
      item
        Name = 'USUARIO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'TABLAID'
        DataType = ftAutoInc
        ParamType = ptInput
        Value = 348
      end>
  end
  object FDUpdateSQL1: TFDUpdateSQL
    Connection = DmFemalog.Fematrack2
    ModifySQL.Strings = (
      
        'if not exists ( select * from FEMALOG.dbo.drData WHERE userid = ' +
        ':OLD_userid AND Tabla = :OLD_Tabla AND Campo = :OLD_Campo and gr' +
        'upo=1)'
      
        '  INSERT INTO FEMALOG.dbo.drData (userid, Tabla, Campo, Insertar' +
        ', Modificar, grupo)'
      
        '             VALUES (:OLD_userid, :OLD_Tabla, :OLD_Campo, isnull' +
        '(:NEW_Insertar,0), isnull(:NEW_Modificar,0),1)'
      '  else'
      '   UPDATE FEMALOG.dbo.drData'
      
        '    SET Insertar = isnull(:NEW_Insertar,0), Modificar = isnull(:' +
        'NEW_Modificar,0)'
      
        '   WHERE userid = :OLD_userid AND Tabla = :OLD_Tabla AND Campo =' +
        ' :OLD_Campo and grupo=1;'
      'SELECT userid, Tabla, Campo, Insertar, Modificar, grupo'
      'FROM FEMALOG.dbo.drData'
      
        'WHERE userid = :OLD_userid AND Tabla = :OLD_Tabla AND Campo = :O' +
        'LD_Campo and grupo=1')
    DeleteSQL.Strings = (
      'DELETE FROM FEMALOG.dbo.drData'
      
        'WHERE userid = :OLD_userid AND Tabla = :OLD_Tabla AND Campo = :O' +
        'LD_Campo')
    FetchRowSQL.Strings = (
      'SELECT userid, Tabla, Campo, Insertar, Modificar, grupo'
      'FROM ('
      'select * from FEMALOG.dbo.drData'
      ') '
      
        'WHERE userid = :OLD_userid AND Tabla = :OLD_Tabla AND Campo = :O' +
        'LD_Campo')
    Left = 464
    Top = 361
  end
end
