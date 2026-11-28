unit Visualizador;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, ExtCtrls, Forms, Dialogs, Controls;

var
  ListaFormularios: TFPList;

procedure MostrarImagem(
  const Caminho: string;
  QuantidadeTotal, IteracaoAtual: integer
);

procedure FecharImagens();
function RetornarTextosInterface(out TextoBotaoAbrir, TextoBotaoFechar: string): Boolean;

implementation

procedure MostrarImagem(
  const Caminho: string;
  QuantidadeTotal, IteracaoAtual: integer
);
var
  Frm: TForm;
  Img: TImage;
  Monitor: TMonitor;
begin

  Frm := TForm.Create(nil);

  try

    Img := TImage.Create(Frm);
    Img.Parent := Frm;

    Img.Picture.LoadFromFile(Caminho);

    Img.Width := Img.Picture.Width;
    Img.Height := Img.Picture.Height;

    Frm.ClientWidth := Img.Width;
    Frm.ClientHeight := Img.Height;

    if(QuantidadeTotal = 1)
    then
    begin
         Frm.Position := poScreenCenter;
    end
    else
    begin

    if (Screen.MonitorCount > 1)
    then
    begin
        Monitor := Screen.Monitors[1]
    end
    else
    begin
       Monitor := Screen.Monitors[0];
    end;

       Frm.Position := poDesigned;
       Frm.Left := Monitor.Left + (Monitor.Width - Frm.Width) div 2 + (IteracaoAtual * 50);
       Frm.Top := Monitor.Top + (Monitor.Height - Frm.Height) div 2 + (IteracaoAtual * 50);
    end;

    Frm.BorderStyle := bsDialog;
    Frm.Caption := ExtractFileName(Caminho);

    Frm.Show;
    Frm.BringToFront;

    ListaFormularios.Add(Frm);

  finally
    //Frm.Free;
  end;
end;

procedure FecharImagens();
var
  IteracaoAtual: Integer;
  FomularioFechar: TForm;
begin
  for IteracaoAtual := 0 to ListaFormularios.Count - 1 do
  begin
       FomularioFechar := TForm(ListaFormularios[IteracaoAtual]);
       FomularioFechar.Close;
  end;
end;

function RetornarTextosInterface(out TextoBotaoAbrir, TextoBotaoFechar: string): Boolean;
begin
  TextoBotaoAbrir := 'ABRIR GIF';
  TextoBotaoFechar := 'FECHAR GIF';
  Result := True;
end;

initialization
  ListaFormularios := TFPList.Create;

end.

