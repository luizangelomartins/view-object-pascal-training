
unit Visualizador;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, ExtCtrls, Forms, Dialogs, Controls,
  FunctionsUtils;

var
  ListaFormularios: TFPList;

procedure MostrarImagens();
procedure FecharImagens();
function RetornarTextosInterface(
  out TextoBotaoAbrir, TextoBotaoFechar: string
): Boolean;

implementation

procedure MostrarImagens();
var
  Frm: TForm;
  Img: TImage;
  Monitor: TMonitor;
  Arquivos: TStringList;
  Iterador, QuantidadeTotal: Integer;
  Caminho: String;
begin
  Arquivos := FunctionsUtils.ListarArquivos('assets');

  try
    QuantidadeTotal := Arquivos.Count;

    for Iterador := 0 to QuantidadeTotal - 1 do
    begin
      Frm := TForm.Create(nil);

      try
        Caminho := Arquivos[Iterador];

        Img := TImage.Create(Frm);
        Img.Parent := Frm;
        Img.Align := alClient;
        Img.Stretch := False;
        Img.Proportional := True;

        Img.Picture.LoadFromFile(Caminho);

        Frm.ClientWidth := Img.Picture.Width;
        Frm.ClientHeight := Img.Picture.Height;

        if QuantidadeTotal = 1 then
        begin
          Frm.Position := poScreenCenter;
        end
        else
        begin
          if Screen.MonitorCount > 1 then
            Monitor := Screen.Monitors[1]
          else
            Monitor := Screen.Monitors[0];

          Frm.Position := poDesigned;

          Frm.Left := Monitor.Left +
            (Monitor.Width - Frm.Width) div 2 +
            (Iterador * 50);

          Frm.Top := Monitor.Top +
            (Monitor.Height - Frm.Height) div 2 +
            (Iterador * 50);
        end;

        Frm.BorderStyle := bsDialog;
        Frm.Caption := ExtractFileName(Caminho);

        ListaFormularios.Add(Frm);

        Frm.Show;
        Frm.BringToFront;

      except
        Frm.Free;
        raise;
      end;
    end;

  finally
    Arquivos.Free;
  end;
end;

procedure FecharImagens();
var
  IteracaoAtual: Integer;
  FormularioFechar: TForm;
begin
  for IteracaoAtual := ListaFormularios.Count - 1 downto 0 do
  begin
    FormularioFechar := TForm(ListaFormularios[IteracaoAtual]);

    ListaFormularios.Delete(IteracaoAtual);

    FormularioFechar.Close;
    FormularioFechar.Free;
  end;
end;

function RetornarTextosInterface(
  out TextoBotaoAbrir, TextoBotaoFechar: string
): Boolean;
begin
  TextoBotaoAbrir := 'ABRIR IMAGENS';
  TextoBotaoFechar := 'FECHAR IMAGENS';

  Result := True;
end;

initialization
  ListaFormularios := TFPList.Create;

finalization
  FecharImagens;
  ListaFormularios.Free;

end.

