unit Unit2;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.Buttons, Vcl.DBCtrls,
  Vcl.StdCtrls, Vcl.Mask, Data.DB, Vcl.Grids, Vcl.DBGrids;

type
  TForm2 = class(TForm)
    Label1: TLabel;
    DBGrid1: TDBGrid;
    Button1: TButton;
    Button2: TButton;
    Button4: TButton;
    Button3: TButton;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    DBText2: TDBText;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    procedure Button4Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form2: TForm2;

implementation

{$R *.dfm}

uses Unit1, DMUnit5;

procedure TForm2.Button1Click(Sender: TObject);
begin
  Button1.Enabled := False;
  Button2.Enabled := True;
  Button3.Enabled := True;
  DataModule5.tbProdutos.Append;

end;

procedure TForm2.Button2Click(Sender: TObject);
begin
  Button2.Enabled := True;
  Button3.Enabled := False;
  if Application.MessageBox('Deseja realmente excluir este registro?', 'Excluir' ,MB_ICONEXCLAMATION+MB_YESNO) = mrYes then
  DataModule5.tbProdutos.Delete;
  DataModule5.tbProdutos.Refresh;
  Button1.Enabled := True;
end;

procedure TForm2.Button3Click(Sender: TObject);
begin
  Button1.Enabled := True;
  Button2.Enabled := True;
  Button3.Enabled := False;
  DataModule5.tbProdutos.Post;
  DataModule5.tbProdutos.Refresh;
end;

procedure TForm2.Button4Click(Sender: TObject);
begin
  DataModule5.tbProdutos.Refresh;
end;

procedure TForm2.FormShow(Sender: TObject);
begin
  DataModule5.tbProdutos.Refresh;
end;

end.
