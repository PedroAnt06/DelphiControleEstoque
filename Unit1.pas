unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus, Vcl.ExtCtrls,
  Vcl.Imaging.pngimage, Vcl.Imaging.jpeg;

type
  TForm1 = class(TForm)
    MainMenu1: TMainMenu;
    Sistema1: TMenuItem;
    Sair1: TMenuItem;
    Cadastros1: TMenuItem;
    CadastrodeProdutos1: TMenuItem;
    Movimentacoes1: TMenuItem;
    GerenciarMovimentaes1: TMenuItem;
    ConsultarMovimentaes1: TMenuItem;
    Panel1: TPanel;
    Image2: TImage;
    Image3: TImage;
    Image4: TImage;
    Panel2: TPanel;
    procedure Sair1Click(Sender: TObject);
    procedure CadastrodeProdutos1Click(Sender: TObject);
    procedure GerenciarMovimentaes1Click(Sender: TObject);
    procedure ConsultarMovimentaes1Click(Sender: TObject);
    procedure Image4Click(Sender: TObject);
    procedure Image3Click(Sender: TObject);
    procedure Image2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

uses DMUnit5, Unit2, Unit3, Unit4;

procedure TForm1.CadastrodeProdutos1Click(Sender: TObject);
begin
  Form2.ShowModal;
end;

procedure TForm1.ConsultarMovimentaes1Click(Sender: TObject);
begin
  Form4.ShowModal;
end;

procedure TForm1.GerenciarMovimentaes1Click(Sender: TObject);
begin
  Form3.ShowModal;
end;

procedure TForm1.Image2Click(Sender: TObject);
begin
  Form4.ShowModal;
end;

procedure TForm1.Image3Click(Sender: TObject);
begin
  Form3.ShowModal;
end;

procedure TForm1.Image4Click(Sender: TObject);
begin
  Form2.ShowModal;
end;

procedure TForm1.Sair1Click(Sender: TObject);
begin
  if Application.MessageBox('Você tem certeza que deseja sair?', 'Encerrar Sistema' ,MB_ICONQUESTION+MB_YESNO) = mrYes then
      Application.Terminate;
end;

end.
