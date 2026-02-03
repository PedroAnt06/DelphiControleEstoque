object Form3: TForm3
  Left = 327
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Cadastro de Movimenta'#231#227'o'
  ClientHeight = 780
  ClientWidth = 1559
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poMainFormCenter
  OnShow = FormShow
  TextHeight = 15
  object Label1: TLabel
    Left = 32
    Top = 24
    Width = 335
    Height = 37
    Caption = 'Gerenciar Movimenta'#231#245'es'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -27
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label2: TLabel
    Left = 40
    Top = 130
    Width = 122
    Height = 15
    Caption = 'Tipo da Movimenta'#231#227'o'
  end
  object Label3: TLabel
    Left = 40
    Top = 203
    Width = 62
    Height = 15
    Caption = 'Data e Hora'
  end
  object Label4: TLabel
    Left = 40
    Top = 275
    Width = 65
    Height = 15
    Caption = 'Respons'#225'vel'
  end
  object Label5: TLabel
    Left = 40
    Top = 355
    Width = 67
    Height = 15
    Caption = 'Observa'#231#245'es'
  end
  object DBText1: TDBText
    Left = 42
    Top = 232
    Width = 135
    Height = 17
    DataField = 'dataHora'
    DataSource = DataModule5.DSMovimentacoes
  end
  object Label6: TLabel
    Left = 976
    Top = 84
    Width = 357
    Height = 37
    Caption = 'Produtos da Movimenta'#231#227'o'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -27
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label7: TLabel
    Left = 976
    Top = 203
    Width = 96
    Height = 15
    Caption = 'Escolha o Produto'
  end
  object Label8: TLabel
    Left = 1200
    Top = 203
    Width = 62
    Height = 15
    Caption = 'Quantidade'
  end
  object Label9: TLabel
    Left = 976
    Top = 568
    Width = 125
    Height = 15
    Caption = 'TOTAL DE PRODUTOS:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label10: TLabel
    Left = 1113
    Top = 568
    Width = 3
    Height = 15
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object DBComboBox1: TDBComboBox
    Left = 40
    Top = 149
    Width = 225
    Height = 23
    Style = csDropDownList
    DataField = 'tipo'
    DataSource = DataModule5.DSMovimentacoes
    Items.Strings = (
      'Entrada no Estoque'
      'Saida do Estoque')
    TabOrder = 0
  end
  object DBEdit2: TDBEdit
    Left = 40
    Top = 296
    Width = 169
    Height = 23
    DataField = 'responsavel'
    DataSource = DataModule5.DSMovimentacoes
    TabOrder = 1
  end
  object DBMemo1: TDBMemo
    Left = 40
    Top = 376
    Width = 289
    Height = 185
    DataField = 'observacoes'
    DataSource = DataModule5.DSMovimentacoes
    TabOrder = 2
  end
  object DBGrid1: TDBGrid
    Left = 392
    Top = 108
    Width = 425
    Height = 444
    DataSource = DataModule5.DSMovimentacoes
    TabOrder = 3
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'tipo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        Title.Caption = 'TIPO'
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = 'Segoe UI'
        Title.Font.Style = [fsBold]
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'dataHora'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        Title.Caption = 'DATAHORA'
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = 'Segoe UI'
        Title.Font.Style = [fsBold]
        Width = 99
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'responsavel'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        Title.Caption = 'RESPONSAVEL'
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = 'Segoe UI'
        Title.Font.Style = [fsBold]
        Visible = True
      end>
  end
  object Button5: TButton
    Left = 49
    Top = 77
    Width = 113
    Height = 38
    Caption = 'Inserir'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    OnClick = Button5Click
  end
  object Button6: TButton
    Left = 196
    Top = 77
    Width = 119
    Height = 38
    Caption = 'Deletar'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 5
    OnClick = Button6Click
  end
  object Button8: TButton
    Left = 256
    Top = 587
    Width = 73
    Height = 25
    Caption = 'Salvar'
    Enabled = False
    TabOrder = 6
    OnClick = Button8Click
  end
  object Button7: TButton
    Left = 706
    Top = 77
    Width = 111
    Height = 25
    Caption = 'Atualizar'
    TabOrder = 7
    OnClick = Button7Click
  end
  object Button9: TButton
    Left = 976
    Top = 142
    Width = 113
    Height = 38
    Caption = 'Inserir'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 8
    OnClick = Button9Click
  end
  object Button10: TButton
    Left = 1200
    Top = 142
    Width = 119
    Height = 38
    Caption = 'Deletar'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 9
    OnClick = Button10Click
  end
  object Button11: TButton
    Left = 1232
    Top = 253
    Width = 89
    Height = 25
    Caption = 'Salvar'
    Enabled = False
    TabOrder = 10
    OnClick = Button11Click
  end
  object DBGrid2: TDBGrid
    Left = 976
    Top = 319
    Width = 357
    Height = 233
    DataSource = DataModule5.DSMovimentacoesProdutos
    TabOrder = 11
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'nomeProduto'
        Title.Caption = 'NOME DO PRODUTO'
        Width = 241
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'qtd'
        Title.Caption = 'QUANTIDADE'
        Width = 78
        Visible = True
      end>
  end
  object DBEdit1: TDBEdit
    Left = 1200
    Top = 224
    Width = 121
    Height = 23
    DataField = 'qtd'
    DataSource = DataModule5.DSMovimentacoesProdutos
    TabOrder = 12
  end
  object DBLookupComboBox1: TDBLookupComboBox
    Left = 976
    Top = 224
    Width = 177
    Height = 23
    DataField = 'idProduto'
    DataSource = DataModule5.DSMovimentacoesProdutos
    KeyField = 'id'
    ListField = 'nome'
    ListSource = DataModule5.DSProdutos
    TabOrder = 13
  end
end
