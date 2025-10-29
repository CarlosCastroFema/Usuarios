object frDerechosUsr: TfrDerechosUsr
  Left = 342
  Top = 123
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Derechos de Usuarios'
  ClientHeight = 655
  ClientWidth = 665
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
  object Label1: TLabel
    Left = 32
    Top = 8
    Width = 26
    Height = 13
    Caption = 'Login'
  end
  object Label2: TLabel
    Left = 32
    Top = 35
    Width = 29
    Height = 13
    Caption = 'Grupo'
  end
  object Label3: TLabel
    Left = 36
    Top = 59
    Width = 227
    Height = 20
    Caption = 'Derechos del Grupo del Usuario'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label4: TLabel
    Left = 32
    Top = 309
    Width = 153
    Height = 20
    Caption = 'Derechos del Usuario'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object EdLogin: TEdit
    Left = 88
    Top = 4
    Width = 201
    Height = 21
    Enabled = False
    TabOrder = 0
  end
  object EdGrupo: TEdit
    Left = 88
    Top = 31
    Width = 285
    Height = 21
    Enabled = False
    TabOrder = 1
  end
  object btnAceptar: TBitBtn
    Left = 179
    Top = 622
    Width = 75
    Height = 25
    Caption = '&Aceptar'
    TabOrder = 2
    OnClick = btnAceptarClick
  end
  object btnCancelar: TBitBtn
    Left = 411
    Top = 622
    Width = 75
    Height = 25
    Caption = '&Cancelar'
    TabOrder = 3
    OnClick = btnCancelarClick
  end
  object cxGrid1: TcxGrid
    Left = 40
    Top = 80
    Width = 617
    Height = 223
    TabOrder = 4
    OnEnter = cxGrid1Enter
    OnExit = cxGrid1Exit
    object cxGrid1DBTableView1: TcxGridDBTableView
      OnKeyDown = cxGrid1DBTableView1KeyDown
      OnKeyPress = cxGrid1DBTableView1KeyPress
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsgDerechos
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.GroupByBox = False
      object cxGrid1DBTableView1grupoid: TcxGridDBColumn
        DataBinding.FieldName = 'grupoid'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object cxGrid1DBTableView1moduloid: TcxGridDBColumn
        Caption = 'Moduloid'
        DataBinding.FieldName = 'moduloid'
        DataBinding.IsNullValueType = True
        Options.Editing = False
        Width = 60
      end
      object cxGrid1DBTableView1modulo: TcxGridDBColumn
        Caption = 'Modulo'
        DataBinding.FieldName = 'modulo'
        DataBinding.IsNullValueType = True
        Width = 200
      end
      object cxGrid1DBTableView1Consulta: TcxGridDBColumn
        DataBinding.FieldName = 'Consulta'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.DisplayGrayed = 'false'
        Properties.NullStyle = nssUnchecked
        Properties.ValueGrayed = 'False'
        Width = 47
      end
      object cxGrid1DBTableView1Insercion: TcxGridDBColumn
        DataBinding.FieldName = 'Insercion'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.DisplayGrayed = 'false'
        Properties.NullStyle = nssUnchecked
        Properties.ValueGrayed = 'False'
        Width = 49
      end
      object cxGrid1DBTableView1Actualizacion: TcxGridDBColumn
        DataBinding.FieldName = 'Actualizacion'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.DisplayGrayed = 'false'
        Properties.NullStyle = nssUnchecked
        Properties.ValueGrayed = 'False'
        Width = 81
      end
      object cxGrid1DBTableView1Borrado: TcxGridDBColumn
        DataBinding.FieldName = 'Borrado'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.DisplayGrayed = 'false'
        Properties.NullStyle = nssUnchecked
        Properties.ValueGrayed = 'False'
        Width = 43
      end
      object cxGrid1DBTableView1Especial1: TcxGridDBColumn
        DataBinding.FieldName = 'Especial1'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.DisplayGrayed = 'false'
        Properties.NullStyle = nssUnchecked
        Properties.ValueGrayed = 'False'
        Width = 52
      end
      object cxGrid1DBTableView1Especial2: TcxGridDBColumn
        DataBinding.FieldName = 'Especial2'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.DisplayGrayed = 'false'
        Properties.NullStyle = nssUnchecked
        Properties.ValueGrayed = 'False'
        Width = 52
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object cxGrid2: TcxGrid
    Left = 32
    Top = 332
    Width = 617
    Height = 284
    TabOrder = 5
    OnEnter = cxGrid1Enter
    OnExit = cxGrid1Exit
    object cxGridDBTableView1: TcxGridDBTableView
      OnKeyDown = cxGridDBTableView1KeyDown
      OnKeyPress = cxGridDBTableView1KeyPress
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsDerechosusr
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.GroupByBox = False
      object cxGridDBTableView1moduloid: TcxGridDBColumn
        Caption = 'Moduloid'
        DataBinding.FieldName = 'moduloid'
        DataBinding.IsNullValueType = True
        Options.Editing = False
        Width = 60
      end
      object cxGridDBTableView1userid: TcxGridDBColumn
        DataBinding.FieldName = 'userid'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object cxGridDBTableView1modulo: TcxGridDBColumn
        Caption = 'Modulo'
        DataBinding.FieldName = 'modulo'
        DataBinding.IsNullValueType = True
        Options.Editing = False
        Width = 200
      end
      object cxGridDBTableView1Consulta: TcxGridDBColumn
        DataBinding.FieldName = 'Consulta'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.DisplayGrayed = 'False'
        Properties.NullStyle = nssUnchecked
        Properties.ValueGrayed = 'False'
        Width = 47
      end
      object cxGridDBTableView1Insercion: TcxGridDBColumn
        DataBinding.FieldName = 'Insercion'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.DisplayGrayed = 'False'
        Properties.NullStyle = nssUnchecked
        Properties.ValueGrayed = 'False'
        Width = 49
      end
      object cxGridDBTableView1Actualizacion: TcxGridDBColumn
        DataBinding.FieldName = 'Actualizacion'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.DisplayGrayed = 'False'
        Properties.NullStyle = nssUnchecked
        Properties.ValueGrayed = 'False'
        Width = 69
      end
      object cxGridDBTableView1Borrado: TcxGridDBColumn
        DataBinding.FieldName = 'Borrado'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.DisplayGrayed = 'False'
        Properties.NullStyle = nssUnchecked
        Properties.ValueGrayed = 'False'
        Width = 43
      end
      object cxGridDBTableView1Especial1: TcxGridDBColumn
        DataBinding.FieldName = 'Especial1'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.DisplayGrayed = 'False'
        Properties.NullStyle = nssUnchecked
        Properties.ValueGrayed = 'False'
        Width = 52
      end
      object cxGridDBTableView1Especial2: TcxGridDBColumn
        DataBinding.FieldName = 'Especial2'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.DisplayGrayed = 'False'
        Properties.NullStyle = nssUnchecked
        Properties.ValueGrayed = 'False'
        Width = 52
      end
    end
    object cxGridLevel1: TcxGridLevel
      GridView = cxGridDBTableView1
    end
  end
  object dsgDerechos: TDataSource
    DataSet = qrderechos
    Left = 224
    Top = 168
  end
  object dsDerechosusr: TDataSource
    DataSet = qrderechosusr
    Left = 210
    Top = 416
  end
  object qrderechos: TFDQuery
    Connection = DmFemalog.Fematrack2
    SQL.Strings = (
      
        ' select m.descripcion as modulo, g.* from grpModulos g, Modulos ' +
        'm'
      #9'   where g.moduloid=m.moduloid and g.grupoid=:grupo'
      #9'   order by m.Descripcion')
    Left = 336
    Top = 176
    ParamData = <
      item
        Name = 'GRUPO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qrderechosusr: TFDQuery
    Connection = DmFemalog.Fematrack2
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateObject = FDUpdateSQL1
    SQL.Strings = (
      
        '    select  m.moduloid, :user as userid,   m.descripcion as modu' +
        'lo, g.Consulta, g.Insercion, g.Actualizacion, g.Borrado, g.Espec' +
        'ial1, g.Especial2 '
      
        #9'  from   Modulos m left outer join usrModulos g  on  g.moduloid' +
        '=m.moduloid and g.userid=:user'
      #9'   order by m.Descripcion')
    Left = 290
    Top = 392
    ParamData = <
      item
        Name = 'USER'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object FDUpdateSQL1: TFDUpdateSQL
    Connection = DmFemalog.Fematrack2
    ModifySQL.Strings = (
      
        ' if not exists (select * from FEMALOG.dbo.usrModulos where  user' +
        'id = :OLD_userid AND moduloid = :OLD_moduloid)'
      '   INSERT INTO FEMALOG.dbo.usrModulos'
      '(userid,moduloid,Consulta, Insercion, Actualizacion, Borrado, '
      '  especial1, especial2)'
      
        'VALUES (:OLD_userid, :OLD_moduloid,  isnull(:NEW_Consulta,0),isn' +
        'ull(:NEW_Insercion,0),isnull(:NEW_Actualizacion,0),isnull(:NEW_B' +
        'orrado,0),isnull(:NEW_Especial1,0),isnull(:NEW_Especial2,0))'
      'else'
      'UPDATE FEMALOG.dbo.usrModulos'
      
        'SET  Consulta = isnull(:NEW_Consulta,0), Insercion = isnull(:NEW' +
        '_Insercion,0), '
      
        '  Actualizacion = isnull(:NEW_Actualizacion,0), Borrado = isnull' +
        '(:NEW_Borrado,0), '
      
        '  Especial1 = isnull(:NEW_Especial1,0), Especial2 = isnull(:NEW_' +
        'Especial2,0)'
      'WHERE userid = :OLD_userid AND moduloid = :OLD_moduloid;'
      
        'SELECT userid, moduloid, Consulta, Insercion, Actualizacion, Bor' +
        'rado, '
      '  especial1, especial2'
      'FROM FEMALOG.dbo.usrModulos'
      'WHERE userid = :OLD_userid AND moduloid = :OLD_moduloid')
    DeleteSQL.Strings = (
      'DELETE FROM FEMALOG.dbo.usrModulos'
      'WHERE userid = :OLD_userid AND moduloid = :OLD_moduloid')
    FetchRowSQL.Strings = (
      
        'SELECT userid, moduloid, Consulta, Insercion, Actualizacion, Bor' +
        'rado, '
      '  especial1, especial2'
      'FROM ('
      'select * from FEMALOG.dbo.usrModulos'
      ') '
      'WHERE userid = :OLD_userid AND moduloid = :OLD_moduloid')
    Left = 248
    Top = 480
  end
end
