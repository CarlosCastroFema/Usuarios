object frDerechos: TfrDerechos
  Left = 418
  Top = 182
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Derechos de Grupos'
  ClientHeight = 468
  ClientWidth = 668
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
    Left = 24
    Top = 16
    Width = 37
    Height = 13
    Caption = 'Nombre'
  end
  object edNombre: TEdit
    Left = 67
    Top = 12
    Width = 273
    Height = 21
    Enabled = False
    TabOrder = 0
  end
  object btnAceptar: TBitBtn
    Left = 215
    Top = 422
    Width = 75
    Height = 25
    Caption = '&Aceptar'
    TabOrder = 1
    OnClick = btnAceptarClick
  end
  object btnCancelar: TBitBtn
    Left = 379
    Top = 422
    Width = 75
    Height = 25
    Caption = '&Cancelar'
    TabOrder = 2
    OnClick = btnCancelarClick
  end
  object cxGrid1: TcxGrid
    Left = 24
    Top = 54
    Width = 617
    Height = 362
    TabOrder = 3
    object cxGrid1DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsDerechos
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsView.GroupByBox = False
      object cxGrid1DBTableView1moduloid: TcxGridDBColumn
        Caption = 'Moduloid'
        DataBinding.FieldName = 'moduloid'
        DataBinding.IsNullValueType = True
        Options.Editing = False
      end
      object cxGrid1DBTableView1grupoid: TcxGridDBColumn
        DataBinding.FieldName = 'grupoid'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object cxGrid1DBTableView1modulo: TcxGridDBColumn
        Caption = 'Modulo'
        DataBinding.FieldName = 'modulo'
        DataBinding.IsNullValueType = True
        Options.Editing = False
        Width = 200
      end
      object cxGrid1DBTableView1Consulta: TcxGridDBColumn
        DataBinding.FieldName = 'Consulta'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        Width = 47
      end
      object cxGrid1DBTableView1Insercion: TcxGridDBColumn
        DataBinding.FieldName = 'Insercion'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        Width = 49
      end
      object cxGrid1DBTableView1Actualizacion: TcxGridDBColumn
        DataBinding.FieldName = 'Actualizacion'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        Width = 78
      end
      object cxGrid1DBTableView1Borrado: TcxGridDBColumn
        DataBinding.FieldName = 'Borrado'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        Width = 58
      end
      object cxGrid1DBTableView1Especial1: TcxGridDBColumn
        DataBinding.FieldName = 'Especial1'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        Width = 52
      end
      object cxGrid1DBTableView1Especial2: TcxGridDBColumn
        DataBinding.FieldName = 'Especial2'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        Width = 76
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object dsDerechos: TDataSource
    DataSet = qrderechos
    Left = 184
    Top = 160
  end
  object qrderechos: TFDQuery
    Connection = DmFemalog.Fematrack2
    UpdateObject = FDUpdateSQL1
    SQL.Strings = (
      
        '  select m.moduloid, :grupo as grupoid,  m.descripcion as modulo' +
        ', g.Consulta, g.Insercion, g.Actualizacion, g.Borrado, g.Especia' +
        'l1, g.Especial2 '
      
        '      from Modulos m left outer join grpModulos g on m.moduloid=' +
        'g.moduloid and g.grupoid=:grupo'
      #9'   order by m.Descripcion')
    Left = 304
    Top = 168
    ParamData = <
      item
        Name = 'GRUPO'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object FDUpdateSQL1: TFDUpdateSQL
    Connection = DmFemalog.Fematrack2
    ModifySQL.Strings = (
      
        ' if not exists (select * from grpmodulos where  grupoid = :OLD_g' +
        'rupoid AND moduloid = :OLD_moduloid)'
      
        '      insert into grpmodulos (grupoid, moduloid, consulta, inser' +
        'cion, actualizacion, borrado, especial1, especial2)'
      
        '    values (:OLD_grupoid,:OLD_moduloid, isnull(:NEW_Consulta,0),' +
        'isnull(:NEW_Insercion,0),isnull(:NEW_Actualizacion,0),isnull(:NE' +
        'W_Borrado,0),isnull(:NEW_Especial1,0),isnull(:NEW_Especial2,0))'
      ''
      ' else'
      'UPDATE FEMALOG.dbo.grpModulos'
      
        'SET grupoid = isnull(:NEW_grupoid,0), Consulta = isnull(:NEW_Con' +
        'sulta,0), Insercion = isnull(:NEW_Insercion,0), '
      
        '  Actualizacion = isnull(:NEW_Actualizacion,0), Borrado = isnull' +
        '(:NEW_Borrado,0), '
      
        '  Especial1 = isnull(:NEW_Especial1,0), Especial2 = isnull(:NEW_' +
        'Especial2,0)'
      'WHERE grupoid = :OLD_grupoid AND moduloid = :OLD_moduloid;'
      'SELECT *'
      'FROM FEMALOG.dbo.grpModulos'
      'WHERE grupoid = :OLD_grupoid AND moduloid = :OLD_moduloid')
    Left = 384
    Top = 224
  end
end
