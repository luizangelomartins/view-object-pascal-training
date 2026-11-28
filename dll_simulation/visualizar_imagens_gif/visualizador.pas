
unit Visualizador;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, ExtCtrls, Forms, Dialogs, Controls, Graphics,
  FunctionsUtils;

procedure MostrarImagens();
procedure FecharImagens();
function RetornarTextosInterface(out TextoBotaoAbrir, TextoBotaoFechar: string): Boolean;

implementation

type
  TVisualizador = class
    procedure TrocarImagem(Sender: TObject);
  end;

var
  Frm: TForm;
  Img: TImage;
  Timer: TTimer;
  ListaCaminhos: TStringList;
  IndiceAtual: Integer;
  InstanciaVisualizador: TVisualizador;

procedure TVisualizador.TrocarImagem(Sender: TObject);
var
  Monitor: TMonitor;
begin
  if ListaCaminhos.Count = 0 then
    Exit;

  if IndiceAtual >= ListaCaminhos.Count then
    IndiceAtual := 0;

  // Verifica se o arquivo existe
  if not FileExists(ListaCaminhos[IndiceAtual]) then
  begin
    Inc(IndiceAtual);

    if IndiceAtual >= ListaCaminhos.Count then
      IndiceAtual := 0;

    Exit;
  end;

  try
    // Carrega a imagem
    Img.Picture.LoadFromFile(ListaCaminhos[IndiceAtual]);

    // Ajusta as dimensões
    Img.Width := Img.Picture.Width;
    Img.Height := Img.Picture.Height;

    Frm.ClientWidth := Img.Width;
    Frm.ClientHeight := Img.Height;

    // Atualiza o título
    Frm.Caption := ExtractFileName(
      ListaCaminhos[IndiceAtual]
    );

    // Centraliza no segundo monitor, se existir
    if Screen.MonitorCount > 1 then
      Monitor := Screen.Monitors[1]
    else
      Monitor := Screen.Monitors[0];

    Frm.Left := Monitor.Left +
      (Monitor.Width - Frm.Width) div 2;

    Frm.Top := Monitor.Top +
      (Monitor.Height - Frm.Height) div 2;

  except
    on E: Exception do
      ShowMessage('Erro ao carregar imagem: ' + E.Message);
  end;

  // Avança para a próxima imagem
  Inc(IndiceAtual);

  if IndiceAtual >= ListaCaminhos.Count then
    IndiceAtual := 0;
end;

procedure MostrarImagens();
var
  Caminhos: TStringList;
begin

  Caminhos := ListarArquivos('assets_gif');

  // Fecha apresentação anterior
  FecharImagens();

  if (Caminhos = nil) or (Caminhos.Count = 0) then
    Exit;

  // Copia os caminhos para a lista interna
  ListaCaminhos.Assign(Caminhos);

  IndiceAtual := 0;

  // Cria a janela
  Frm := TForm.Create(nil);

  Frm.BorderStyle := bsDialog;
  Frm.Position := poScreenCenter;

  // Cria o componente de imagem
  Img := TImage.Create(Frm);
  Img.Parent := Frm;
  Img.Align := alClient;
  Img.Stretch := False;
  Img.Proportional := False;
  Img.Center := True;

  // Cria o timer
  Timer := TTimer.Create(Frm);
  Timer.Interval := 50;
  Timer.OnTimer := @InstanciaVisualizador.TrocarImagem;
  Timer.Enabled := False;

  // Exibe a janela
  Frm.Show;
  Frm.BringToFront;

  // Exibe a primeira imagem imediatamente
  InstanciaVisualizador.TrocarImagem(nil);

  // Inicia a troca automática
  Timer.Enabled := True;
end;

procedure FecharImagens();
begin
  // Para o timer
  if Assigned(Timer) then
  begin
    Timer.Enabled := False;
    FreeAndNil(Timer);
  end;

  // Fecha a janela
  if Assigned(Frm) then
    FreeAndNil(Frm);

  Img := nil;

  // Limpa a lista
  if Assigned(ListaCaminhos) then
    ListaCaminhos.Clear;

  IndiceAtual := 0;
end;

function RetornarTextosInterface(out TextoBotaoAbrir, TextoBotaoFechar: string): Boolean;
begin
  TextoBotaoAbrir := 'ABRIR GIF';
  TextoBotaoFechar := 'FECHAR GIF';
  Result := True;
end;

initialization
  ListaCaminhos := TStringList.Create;
  InstanciaVisualizador := TVisualizador.Create;

  Frm := nil;
  Img := nil;
  Timer := nil;
  IndiceAtual := 0;

finalization
  FecharImagens();

  InstanciaVisualizador.Free;
  ListaCaminhos.Free;

end.

