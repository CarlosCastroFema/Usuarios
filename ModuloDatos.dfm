object DmFemalog: TDmFemalog
  OldCreateOrder = False
  Height = 252
  Width = 495
  object fematrack: TADOConnection
    Connected = True
    ConnectionString = 
      'Provider=SQLOLEDB.1;Password=G0ldf1ng3r3006;Persist Security Inf' +
      'o=True;User ID=sa;Initial Catalog=FEMALOG;Data Source=192.168.0.' +
      '242;Use Procedure for Prepare=1;Auto Translate=True;Packet Size=' +
      '4096;Workstation ID=AMARTINEZ;Use Encryption for Data=False;Tag ' +
      'with column collation when possible=False'
    IsolationLevel = ilReadCommitted
    LoginPrompt = False
    Mode = cmReadWrite
    Provider = 'SQLOLEDB.1'
    AfterDisconnect = fematrackAfterDisconnect
    Left = 32
    Top = 16
  end
  object spfechahora: TADOStoredProc
    Connection = fematrack
    ProcedureName = 'getnow;1'
    Parameters = <>
    Left = 152
    Top = 104
  end
  object qrtime: TADOQuery
    Connection = fematrack
    Parameters = <>
    SQL.Strings = (
      'SET LOCK_TIMEOUT 10000')
    Left = 88
    Top = 88
  end
  object CertaTrack: TADOConnection
    ConnectionString = 
      'Provider=SQLOLEDB.1;Persist Security Info=False;User ID=sa;Initi' +
      'al Catalog=CERTA;Data Source=192.168.0.119;Use Procedure for Pre' +
      'pare=1;Auto Translate=True;Packet Size=4096;Application Name=fem' +
      'atrack;Workstation ID=OCERON-W7;Use Encryption for Data=False;Ta' +
      'g with column collation when possible=False;'
    IsolationLevel = ilRepeatableRead
    LoginPrompt = False
    Provider = 'SQLOLEDB.1'
    AfterDisconnect = fematrackAfterDisconnect
    Left = 104
    Top = 24
  end
  object Advantage: TADOConnection
    CommandTimeout = 1600
    Connected = True
    ConnectionString = 
      'Provider=Advantage.OLEDB.1;User ID=ADSSYS;Data Source=\\192.168.' +
      '0.126:2001\ads\fematransfer.add;Initial Catalog=fematransfer.add' +
      ';Mode=ReadWrite;Persist Security Info=False;Advantage Character ' +
      'Data Type=ADS_ANSI;Advantage Compression="";Advantage Encryption' +
      ' Password="";Advantage Filter Options=IGNORE_WHEN_COUNTING;Advan' +
      'tage Locking Mode=ADS_COMPATIBLE_LOCKING;Advantage Security Mode' +
      '=ADS_CHECKRIGHTS;Advantage Server Type=ADS_LOCAL_SERVER | ADS_AI' +
      'S_SERVER;Increment User Count=FALSE;Show Deleted Records in DBF ' +
      'Tables with Advantage=FALSE;Stored Procedure Connection=FALSE;Ad' +
      'vantage Table Type=ADS_CDX;Trim Trailing Spaces=FALSE;Use NULL v' +
      'alues in DBF Tables with Advantage=FALSE;Advantage Communication' +
      ' Type=TCP_IP;FIPS=FALSE;EncryptionType="";DDPassword="";TLSCiphe' +
      'rs="";TLSCertificate="";TLSCommonName="";'
    LoginPrompt = False
    Mode = cmReadWrite
    Provider = 'Advantage.OLEDB.1'
    Left = 32
    Top = 128
  end
  object Savexls: TSaveDialog
    DefaultExt = '.xlsx'
    Filter = 'Excel|*.xlsx'
    Options = [ofOverwritePrompt, ofHideReadOnly]
    Left = 328
    Top = 56
  end
  object qrexport: TQExport4Xlsx
    About = '(About EMS AdvancedExport)'
    _Version = '4.8.1.1'
    ShowFile = True
    Formats.DecimalSeparator = '.'
    Formats.ThousandSeparator = ','
    Formats.DateSeparator = '/'
    Formats.TimeSeparator = ':'
    Formats.BooleanTrue = 'Verdadero'
    Formats.BooleanFalse = 'Falso'
    Formats.IntegerFormat = '######0'
    Formats.FloatFormat = '#,###,##0.00'
    Formats.DateFormat = 'dd/MM/yyyy'
    Formats.TimeFormat = 'HH:mm'
    Formats.DateTimeFormat = 'dd/MM/yyyy HH:mm'
    Formats.CurrencyFormat = '$#,###,##0.00'
    UserFormats.Strings = (
      'fechalleg=dd/MM/yyyy HH:mm'
      'fechasal=dd/MM/yyyy HH:mm')
    SheetName = 'Hoja1'
    XlsxOptions.HeaderStyle.Font.Charset = DEFAULT_CHARSET
    XlsxOptions.HeaderStyle.Font.Color = clBlack
    XlsxOptions.HeaderStyle.Font.Height = -15
    XlsxOptions.HeaderStyle.Font.Name = 'Calibri'
    XlsxOptions.HeaderStyle.Font.Style = [fsBold]
    XlsxOptions.HeaderStyle.BackgroundColor = clMoneyGreen
    XlsxOptions.HeaderStyle.UseBorder = True
    XlsxOptions.CaptionRowStyle.Font.Charset = DEFAULT_CHARSET
    XlsxOptions.CaptionRowStyle.Font.Color = clBlack
    XlsxOptions.CaptionRowStyle.Font.Height = -15
    XlsxOptions.CaptionRowStyle.Font.Name = 'Calibri'
    XlsxOptions.CaptionRowStyle.Font.Style = []
    XlsxOptions.DataStyle.Font.Charset = DEFAULT_CHARSET
    XlsxOptions.DataStyle.Font.Color = clBlack
    XlsxOptions.DataStyle.Font.Height = -15
    XlsxOptions.DataStyle.Font.Name = 'Calibri'
    XlsxOptions.DataStyle.Font.Style = []
    XlsxOptions.FooterStyle.Font.Charset = DEFAULT_CHARSET
    XlsxOptions.FooterStyle.Font.Color = clBlack
    XlsxOptions.FooterStyle.Font.Height = -15
    XlsxOptions.FooterStyle.Font.Name = 'Calibri'
    XlsxOptions.FooterStyle.Font.Style = []
    XlsxOptions.StripStyleType = ssRow
    XlsxOptions.StripStylesList = <>
    XlsxOptions.PageSettings.MarginLeft = 0.700000000000000000
    XlsxOptions.PageSettings.MarginRight = 0.700000000000000000
    XlsxOptions.PageSettings.MarginTop = 0.750000000000000000
    XlsxOptions.PageSettings.MarginBottom = 0.750000000000000000
    XlsxOptions.PageSettings.Header = 0.300000000000000000
    XlsxOptions.PageSettings.Footer = 0.300000000000000000
    Left = 384
    Top = 120
  end
  object Maximo: TADOConnection
    ConnectionString = 
      'Provider=DB2OLEDB.1;Password=M4x1m0mx;Persist Security Info=True' +
      ';User ID=maximo;Initial Catalog=maximo;Data Source=maxim;Databas' +
      'e Name=maximo;Network Address=192.168.0.7;Network Port=50000;Pac' +
      'kage Collection=maximo;Default Schema=maximo;DBMS Platform=DB2/N' +
      'T'
    LoginPrompt = False
    Mode = cmReadWrite
    Provider = 'DB2OLEDB.1'
    Left = 240
    Top = 120
  end
  object femalog: TADOConnection
    CommandTimeout = 1600
    Connected = True
    ConnectionString = 
      'Provider=Advantage.OLEDB.1;User ID=ADSSYS;Data Source=//192.168.' +
      '0.126:2001/ads/femacarr.add;Initial Catalog=femacarr.add;Mode=Re' +
      'adWrite;Persist Security Info=False;Advantage Character Data Typ' +
      'e=ADS_ANSI;Advantage Compression="";Advantage Encryption Passwor' +
      'd="";Advantage Filter Options=IGNORE_WHEN_COUNTING;Advantage Loc' +
      'king Mode=ADS_COMPATIBLE_LOCKING;Advantage Security Mode=ADS_CHE' +
      'CKRIGHTS;Advantage Server Type=ADS_REMOTE_SERVER | ADS_AIS_SERVE' +
      'R;Increment User Count=FALSE;Show Deleted Records in DBF Tables ' +
      'with Advantage=FALSE;Stored Procedure Connection=FALSE;Advantage' +
      ' Table Type=ADS_CDX;Trim Trailing Spaces=FALSE;Use NULL values i' +
      'n DBF Tables with Advantage=FALSE;Advantage Communication Type=T' +
      'CP_IP;FIPS=FALSE;EncryptionType="";DDPassword="";TLSCiphers="";T' +
      'LSCertificate="";TLSCommonName="";'
    LoginPrompt = False
    Mode = cmReadWrite
    Provider = 'Advantage.OLEDB.1'
    Left = 176
    Top = 176
  end
  object ADOConnection1x: TADOConnection
    CommandTimeout = 1600
    Connected = True
    ConnectionString = 
      'Provider=Advantage.OLEDB.1;User ID=ADSSYS;Data Source=//192.168.' +
      '0.126:2001/ads/fematransfer.add;Initial Catalog=fematransfer.add' +
      ';Mode=ReadWrite;Persist Security Info=False;Advantage Character ' +
      'Data Type=ADS_ANSI;Advantage Compression="";Advantage Encryption' +
      ' Password="";Advantage Filter Options=IGNORE_WHEN_COUNTING;Advan' +
      'tage Locking Mode=ADS_COMPATIBLE_LOCKING;Advantage Security Mode' +
      '=ADS_CHECKRIGHTS;Advantage Server Type=ADS_LOCAL_SERVER | ADS_AI' +
      'S_SERVER;Increment User Count=FALSE;Show Deleted Records in DBF ' +
      'Tables with Advantage=FALSE;Stored Procedure Connection=FALSE;Ad' +
      'vantage Table Type=ADS_CDX;Trim Trailing Spaces=FALSE;Use NULL v' +
      'alues in DBF Tables with Advantage=FALSE;Advantage Communication' +
      ' Type=TCP_IP;FIPS=FALSE;EncryptionType="";DDPassword="";TLSCiphe' +
      'rs="";TLSCertificate="";TLSCommonName="";'
    LoginPrompt = False
    Mode = cmReadWrite
    Provider = 'Advantage.OLEDB.1'
    Left = 376
    Top = 176
  end
  object Fematrack2: TFDConnection
    Params.Strings = (
      'Server=192.168.0.242'
      'User_Name=sa'
      'password=G0ldf1ng3r3006'
      'ApplicationName=FematrackUsr'
      'Workstation=OMARCERONLENOVO'
      'DATABASE=FEMALOG'
      'MARS=yes'
      'DriverID=MSSQL')
    Connected = True
    LoginPrompt = False
    Left = 216
    Top = 40
  end
  object Femacarr: TADOConnection
    CommandTimeout = 1600
    Connected = True
    ConnectionString = 
      'Provider=Advantage.OLEDB.1;User ID=ADSSYS;Data Source=\\192.168.' +
      '0.126:2001\ads\femacarr.add;Initial Catalog=femacarr.add;Mode=Re' +
      'adWrite;Persist Security Info=False;Advantage Character Data Typ' +
      'e=ADS_ANSI;Advantage Compression="";Advantage Encryption Passwor' +
      'd="";Advantage Filter Options=IGNORE_WHEN_COUNTING;Advantage Loc' +
      'king Mode=ADS_COMPATIBLE_LOCKING;Advantage Security Mode=ADS_CHE' +
      'CKRIGHTS;Advantage Server Type=ADS_LOCAL_SERVER | ADS_AIS_SERVER' +
      ';Increment User Count=FALSE;Show Deleted Records in DBF Tables w' +
      'ith Advantage=FALSE;Stored Procedure Connection=FALSE;Advantage ' +
      'Table Type=ADS_CDX;Trim Trailing Spaces=FALSE;Use NULL values in' +
      ' DBF Tables with Advantage=FALSE;Advantage Communication Type=TC' +
      'P_IP;FIPS=FALSE;EncryptionType="";DDPassword="";TLSCiphers="";TL' +
      'SCertificate="";TLSCommonName=""'
    LoginPrompt = False
    Mode = cmReadWrite
    Provider = 'Advantage.OLEDB.1'
    Left = 88
    Top = 176
  end
end
