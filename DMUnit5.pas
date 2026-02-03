unit DMUnit5;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MySQL,
  FireDAC.Phys.MySQLDef, FireDAC.VCLUI.Wait, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.DApt, FireDAC.Comp.Client, Data.DB,
  FireDAC.Comp.DataSet, Unit3, Vcl.Forms, Winapi.Windows;

type
  TDataModule5 = class(TDataModule)
    Conexao: TFDConnection;
    tbProdutos: TFDTable;
    tbMovimentacoes: TFDTable;
    tbMovimentacoesProdutos: TFDTable;
    DSProdutos: TDataSource;
    DSMovimentacoes: TDataSource;
    DSMovimentacoesProdutos: TDataSource;
    sqlAumentaEstoque: TFDCommand;
    sqlDiminuiEstoque: TFDCommand;
    sqlMovimentacoes: TFDQuery;
    DSsqlMovimentacoes: TDataSource;
    tbProdutosid: TFDAutoIncField;
    tbProdutosnome: TStringField;
    tbProdutosfabricante: TStringField;
    tbProdutosvalidade: TDateField;
    tbProdutosestoqueAtual: TIntegerField;
    tbMovimentacoesid: TFDAutoIncField;
    tbMovimentacoestipo: TStringField;
    tbMovimentacoesdataHora: TDateTimeField;
    tbMovimentacoesresponsavel: TStringField;
    tbMovimentacoesobservacoes: TMemoField;
    tbMovimentacoesProdutosid: TFDAutoIncField;
    tbMovimentacoesProdutosidMovimentacao: TIntegerField;
    tbMovimentacoesProdutosidProduto: TIntegerField;
    tbMovimentacoesProdutosqtd: TIntegerField;
    tbMovimentacoesProdutosnomeProduto: TStringField;
    sqlMovimentacoesProdutos: TFDQuery;
    DSsqlMovimentacoesProdutos: TDataSource;
    sqlMovimentacoesProdutosid: TFDAutoIncField;
    sqlMovimentacoesProdutosidMovimentacao: TIntegerField;
    sqlMovimentacoesProdutosidProduto: TIntegerField;
    sqlMovimentacoesProdutosqtd: TIntegerField;
    sqlMovimentacoesProdutosnomeProduto: TStringField;
    procedure tbMovimentacoesProdutosAfterPost(DataSet: TDataSet);
    procedure tbMovimentacoesProdutosAfterDelete(DataSet: TDataSet);
    procedure calcularTotais;
    procedure tbMovimentacoesAfterScroll(DataSet: TDataSet);
    procedure tbMovimentacoesProdutosBeforeDelete(DataSet: TDataSet);
    procedure tbMovimentacoesBeforeDelete(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DataModule5: TDataModule5;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses Unit1, Unit2, Unit4;

{$R *.dfm}

procedure TDataModule5.calcularTotais;
var
  totais: Integer;
begin

  if tbMovimentacoesProdutos.State in [dsBrowse] then
  begin
  tbMovimentacoesProdutos.First;

    while not tbMovimentacoesProdutos.Eof do
    begin
      totais := totais + tbMovimentacoesProdutos .FieldByName('qtd').Value;

      tbMovimentacoesProdutos.Next;
    end;

    Form3.label10.Caption := IntToStr(totais);
  end;

end;

procedure TDataModule5.tbMovimentacoesAfterScroll(DataSet: TDataSet);
begin
  calcularTotais;
end;

procedure TDataModule5.tbMovimentacoesBeforeDelete(DataSet: TDataSet);
begin
  if tbMovimentacoesProdutos.RecordCount > 0 then
  begin
    Application.MessageBox('Existem produto cadastrados nessa movimentação. Exclua-os primeiro.', 'Excluir' , MB_ICONWARNING+MB_OK);
    abort;
  end;

end;

procedure TDataModule5.tbMovimentacoesProdutosAfterDelete(DataSet: TDataSet);
begin
  calcularTotais;

end;

procedure TDataModule5.tbMovimentacoesProdutosAfterPost(DataSet: TDataSet);
begin
  calcularTotais;

  if (tbMovimentacoes.FieldByName('tipo').Value = 'Entrada no Estoque') then
  begin
    sqlAumentaEstoque.ParamByName('pId').Value := tbMovimentacoesProdutos.FieldByName('idProduto').Value;
    sqlAumentaEstoque.ParamByname('pQtd').Value := tbMovimentacoesProdutos.FieldByName('qtd').Value;
    sqlAumentaEstoque.Execute;
  end;

  if (tbMovimentacoes.FieldByName('tipo').Value = 'Saída do Estoque') then
  begin
    sqlDiminuiEstoque.ParamByName('pId').Value := tbMovimentacoesProdutos.FieldByName('idProduto').Value;
    sqlDiminuiEstoque.ParamByname('pQtd').Value := tbMovimentacoesProdutos.FieldByName('qtd').Value;
    sqlDiminuiEstoque.Execute;
  end;

end;

procedure TDataModule5.tbMovimentacoesProdutosBeforeDelete(DataSet: TDataSet);
begin

  if (tbMovimentacoes.FieldByName('tipo').Value = 'Entrada no Estoque') then
  begin
    sqlDiminuiEstoque.ParamByName('pId').Value := tbMovimentacoesProdutos.FieldByName('idProduto').Value;
    sqlDiminuiEstoque.ParamByname('pQtd').Value := tbMovimentacoesProdutos.FieldByName('qtd').Value;
    sqlDiminuiEstoque.Execute;
  end;

  if (tbMovimentacoes.FieldByName('tipo').Value = 'Saída do Estoque') then
  begin
    sqlAumentaEstoque.ParamByName('pId').Value := tbMovimentacoesProdutos.FieldByName('idProduto').Value;
    sqlAumentaEstoque.ParamByname('pQtd').Value := tbMovimentacoesProdutos.FieldByName('qtd').Value;
    sqlAumentaEstoque.Execute;
  end;

end;

end.
