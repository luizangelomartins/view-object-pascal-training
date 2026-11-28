unit Unit1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, ExtCtrls,
  Visualizador, FunctionsUtils;

type

  { Tprincipal_form }

  Tprincipal_form = class(TForm)
    button_close_system: TButton;
    button_close: TButton;
    button_open: TButton;
    Image1: TImage;
    procedure button_closeClick(Sender: TObject);
    procedure button_close_systemClick(Sender: TObject);
    procedure button_openClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private

  public

  end;

var
  principal_form: Tprincipal_form;

implementation

{$R *.lfm}

{ Tprincipal_form }

procedure Tprincipal_form.button_openClick(Sender: TObject);
var
  IteracaoAtual: Integer;
  Arquivos: TStringList;
begin
  Visualizador.MostrarImagens();
end;

procedure Tprincipal_form.button_closeClick(Sender: TObject);
begin
  Visualizador.FecharImagens();
end;

procedure Tprincipal_form.button_close_systemClick(Sender: TObject);
begin
  principal_form.Close;
end;

procedure Tprincipal_form.FormCreate(Sender: TObject);
var
  TextoBotaoAbrir: string;
  TextoBotaoFechar: string;
begin
  Visualizador.RetornarTextosInterface(TextoBotaoAbrir, TextoBotaoFechar);
  button_open.Caption:=TextoBotaoAbrir;
  button_close.Caption:=TextoBotaoFechar;

end;

end.

