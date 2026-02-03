object Form2: TForm2
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Cadastro de Produtos'
  ClientHeight = 501
  ClientWidth = 972
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnShow = FormShow
  TextHeight = 15
  object Label1: TLabel
    Left = 48
    Top = 48
    Width = 279
    Height = 37
    Caption = 'Cadastro de Produtos'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -27
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object DBText2: TDBText
    Left = 40
    Top = 311
    Width = 63
    Height = 17
    DataField = 'estoqueAtual'
    DataSource = DataModule5.DSProdutos
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label6: TLabel
    Left = 40
    Top = 165
    Width = 96
    Height = 15
    Caption = 'Nome do Produto'
  end
  object Label7: TLabel
    Left = 40
    Top = 215
    Width = 55
    Height = 15
    Caption = 'Fabricante'
  end
  object Label8: TLabel
    Left = 288
    Top = 215
    Width = 44
    Height = 15
    Caption = 'Validade'
  end
  object Label9: TLabel
    Left = 40
    Top = 290
    Width = 127
    Height = 15
    Caption = 'Quantidade em Estoque'
  end
  object DBGrid1: TDBGrid
    Left = 512
    Top = 114
    Width = 349
    Height = 327
    DataSource = DataModule5.DSProdutos
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'nome'
        Title.Caption = 'NOME DO PRODUTO'
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = 'Segoe UI'
        Title.Font.Style = [fsBold]
        Width = 219
        Visible = True
      end>
  end
  object Button1: TButton
    Left = 54
    Top = 101
    Width = 113
    Height = 38
    Caption = 'Inserir'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 208
    Top = 101
    Width = 119
    Height = 38
    Caption = 'Deletar'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    OnClick = Button2Click
  end
  object Button4: TButton
    Left = 750
    Top = 62
    Width = 111
    Height = 25
    Caption = 'Atualizar'
    TabOrder = 3
    OnClick = Button4Click
  end
  object Button3: TButton
    Left = 334
    Top = 307
    Width = 73
    Height = 25
    Caption = 'Salvar'
    Enabled = False
    TabOrder = 4
    OnClick = Button3Click
  end
  object DBEdit4: TDBEdit
    Left = 40
    Top = 186
    Width = 367
    Height = 23
    DataField = 'nome'
    DataSource = DataModule5.DSProdutos
    TabOrder = 5
  end
  object DBEdit5: TDBEdit
    Left = 40
    Top = 236
    Width = 199
    Height = 23
    DataField = 'fabricante'
    DataSource = DataModule5.DSProdutos
    TabOrder = 6
  end
  object DBEdit6: TDBEdit
    Left = 288
    Top = 236
    Width = 119
    Height = 23
    DataField = 'validade'
    DataSource = DataModule5.DSProdutos
    MaxLength = 10
    TabOrder = 7
  end
end
