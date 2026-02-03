unit Unit3;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.DBCtrls, Vcl.Mask,
  Vcl.ExtCtrls, Vcl.Buttons, Data.DB, Vcl.Grids, Vcl.DBGrids;

type
  TForm3 = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    DBComboBox1: TDBComboBox;
    Label3: TLabel;
    Label4: TLabel;
    DBEdit2: TDBEdit;
    Label5: TLabel;
    DBMemo1: TDBMemo;
    DBGrid1: TDBGrid;
    DBText1: TDBText;
    Button5: TButton;
    Button6: TButton;
    Button8: TButton;
    Button7: TButton;
    Label6: TLabel;
    Button9: TButton;
    Button10: TButton;
    Button11: TButton;
    DBGrid2: TDBGrid;
    Label7: TLabel;
    Label8: TLabel;
    DBEdit1: TDBEdit;
    DBLookupComboBox1: TDBLookupComboBox;
    Label9: TLabel;
    Label10: TLabel;
    procedure DBNavigator1Click(Sender: TObject; Button: TNavigateBtn);
    procedure Button9Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure Button8Click(Sender: TObject);
    procedure Button10Click(Sender: TObject);
    procedure Button11Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form3: TForm3;

implementation

{$R *.dfm}

uses DMUnit5;

procedure TForm3.Button5Click(Sender: TObject);
begin
  Button5.Enabled := False;
  Button6.Enabled := True;
  Button7.Enabled := True;
  Button8.Enabled := True;
  DataModule5.tbMovimentacoes.Append;
  DataModule5.tbMovimentacoes.FieldByName('dataHora').AsDateTime := Now;

end;

procedure TForm3.Button6Click(Sender: TObject);
begin
  Button6.Enabled := True;
  Button7.Enabled := True;
  if Application.MessageBox('Deseja realmente excluir este registro?', 'Excluir' ,MB_ICONEXCLAMATION+MB_YESNO) = mrYes then
  DataModule5.tbMovimentacoes.Delete;
  DataModule5.tbMovimentacoes.Refresh;
  Button5.Enabled := True;
end;

procedure TForm3.Button7Click(Sender: TObject);
begin
  DataModule5.tbMovimentacoes.Refresh;
end;


procedure TForm3.Button8Click(Sender: TObject);
begin
  Button5.Enabled := True;
  Button6.Enabled := True;
  Button7.Enabled := False;
  DataModule5.tbMovimentacoes.Post;
  DataModule5.tbMovimentacoes.Refresh;
end;

procedure TForm3.Button9Click(Sender: TObject);
begin
  Button9.Enabled := False;
  Button10.Enabled := False;
  Button11.Enabled := True;
  DataModule5.tbMovimentacoesProdutos.Append;
end;

procedure TForm3.Button10Click(Sender: TObject);
begin
  Button10.Enabled := True;
  Button11.Enabled := False;
  if Application.MessageBox('Deseja realmente excluir este registro?', 'Excluir' ,MB_ICONEXCLAMATION+MB_YESNO) = mrYes then
  DataModule5.tbMovimentacoesProdutos.Delete;
  DataModule5.tbMovimentacoesProdutos.Refresh;
  Button9.Enabled := True;
end;

procedure TForm3.Button11Click(Sender: TObject);
begin
  Button9.Enabled := True;
  Button10.Enabled := True;
  Button11.Enabled := False;
  DataModule5.tbMovimentacoesProdutos.Post;
  DataModule5.tbMovimentacoesProdutos.Refresh;
end;


procedure TForm3.DBNavigator1Click(Sender: TObject; Button: TNavigateBtn);
begin
  if button = nbInsert then
  begin
    DataModule5.tbMovimentacoes.FieldByName('dataHora').value := Now;
  end;

end;


procedure TForm3.FormShow(Sender: TObject);
begin
  DataModule5.calcularTotais;
end;

end.
