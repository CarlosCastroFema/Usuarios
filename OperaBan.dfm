object fropban: Tfropban
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Operador bloqueado para lugar'
  ClientHeight = 233
  ClientWidth = 559
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Verdana'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Notas: TLabel
    Left = 63
    Top = 16
    Width = 32
    Height = 13
    Caption = 'Notas'
  end
  object ednotas: TMemo
    Left = 63
    Top = 40
    Width = 433
    Height = 113
    TabOrder = 0
  end
  object btncontinuar: TBitBtn
    Left = 156
    Top = 181
    Width = 75
    Height = 25
    Caption = 'Continuar'
    TabOrder = 1
    OnClick = btncontinuarClick
  end
  object BitBtn2: TBitBtn
    Left = 328
    Top = 181
    Width = 75
    Height = 25
    Caption = 'Cancelar'
    TabOrder = 2
    OnClick = BitBtn2Click
  end
  object spchaban: TADOStoredProc
    Connection = DmFemalog.fematrack
    ProcedureName = 'spchecaopban;1'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = Null
      end
      item
        Name = '@operador'
        Attributes = [paNullable]
        DataType = ftInteger
        Precision = 10
        Value = Null
      end
      item
        Name = '@origen'
        Attributes = [paNullable]
        DataType = ftInteger
        Precision = 10
        Value = Null
      end
      item
        Name = '@destino'
        Attributes = [paNullable]
        DataType = ftInteger
        Precision = 10
        Value = Null
      end
      item
        Name = '@tipo'
        Attributes = [paNullable]
        DataType = ftInteger
        Precision = 10
        Value = Null
      end>
    Left = 437
    Top = 182
  end
end
