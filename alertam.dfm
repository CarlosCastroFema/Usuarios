object frAlerta: TfrAlerta
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Alerta Mensaje Importante'
  ClientHeight = 259
  ClientWidth = 517
  Color = clMaroon
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Verdana'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object edmensaje: TMemo
    Left = 18
    Top = 8
    Width = 481
    Height = 210
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Verdana'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
  end
  object btnSalir: TBitBtn
    Left = 221
    Top = 224
    Width = 75
    Height = 25
    Caption = 'Salir'
    DoubleBuffered = True
    ModalResult = 1
    ParentDoubleBuffered = False
    TabOrder = 1
  end
end
