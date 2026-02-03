unit Unit4;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Data.DB,
  Vcl.Grids, Vcl.DBGrids, Vcl.Mask;

type
  TForm4 = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Panel2: TPanel;
    Panel3: TPanel;
    MaskEdit1: TMaskEdit;
    Label2: TLabel;
    MaskEdit2: TMaskEdit;
    Label3: TLabel;
    Button1: TButton;
    DBGrid1: TDBGrid;
    DBGrid2: TDBGrid;
    Label4: TLabel;
    Label5: TLabel;
    procedure Button1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form4: TForm4;

implementation

{$R *.dfm}

uses DMUnit5;

procedure TForm4.Button1Click(Sender: TObject);
begin
  DataModule5.sqlMovimentacoes.Close;
  DataModule5.sqlMovimentacoes.SQL.Clear;
  DataModule5.sqlMovimentacoes.SQL.Text := 'SELECT * FROM movimentacoes WHERE Date(dataHora) BETWEEN :pDataInicial AND :pDataFinal';
  DataModule5.sqlMovimentacoes.ParamByName('pDataInicial').Value := FormatDateTime('YYYY-MM-DD',StrToDate(MaskEdit1.Text));
  DataModule5.sqlMovimentacoes.ParamByName('pDataFinal').Value := FormatDateTime('YYYY-MM-DD',StrToDate(MaskEdit2.Text));
  DataModule5.sqlMovimentacoes.Open;

  Label5.Caption := IntToStr(DataModule5.sqlMovimentacoes.RecordCount);

end;



procedure TForm4.FormShow(Sender: TObject);
begin
  DataModule5.sqlMovimentacoes.Refresh;
  DataModule5.sqlMovimentacoesProdutos.Refresh;
end;

end.
