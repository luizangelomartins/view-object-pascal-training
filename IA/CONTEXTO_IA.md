# 📋 Contexto para Continuidade do Desenvolvimento

**Visualizador de Imagens · Object Pascal · Lazarus · Free Pascal · Linux**

---

## 1. Contexto geral

Estou desenvolvendo um visualizador de imagens utilizando:

* **Object Pascal**
* **Lazarus**
* **Free Pascal**
* **Linux**

Quero aprender enquanto desenvolvo. É importante explicar as soluções, não apenas entregar código pronto.

---

## 2. Preferências de desenvolvimento

Estas são regras importantes:

* Priorizar componentes nativos do Lazarus.
* Evitar bibliotecas externas e pacotes adicionais.
* Separar funcionalidades em units independentes.
* Utilizar parâmetros para comunicação entre procedures e functions.
* Manter o código simples e organizado.
* Explicar o funcionamento das soluções.
* Não transformar desnecessariamente o código em uma arquitetura complexa.
* Respeitar o código existente e evoluir gradualmente.
* Estou aprendendo Object Pascal, portanto as explicações devem ser didáticas.

---

## 3. Estrutura atual

Existe uma unit chamada `Visualizador.pas`. Sua responsabilidade é abrir imagens em formulários independentes.

### Interface atual

```pascal
procedure MostrarImagem(
  const Caminho: string;
  QuantidadeTotal, IteracaoAtual: integer
);
```

### Parâmetros

* **`Caminho`**: caminho completo da imagem.
* **`QuantidadeTotal`**: quantidade total de imagens.
* **`IteracaoAtual`**: índice da imagem atual no processamento.

---

## 4. Funcionamento do visualizador

A unit utiliza:

```pascal
TForm
TImage
TMonitor
Screen.Monitors
```

Os formulários são criados dinamicamente:

```pascal
Frm := TForm.Create(nil);
```

As imagens também:

```pascal
Img := TImage.Create(Frm);
Img.Parent := Frm;
```

### Carregamento

```pascal
Img.Picture.LoadFromFile(Caminho);
```

### Dimensionamento automático

```pascal
Img.Width := Img.Picture.Width;
Img.Height := Img.Picture.Height;
Frm.ClientWidth := Img.Width;
Frm.ClientHeight := Img.Height;
```

### Abertura

```pascal
Frm.Show;
Frm.BringToFront;
```

> É importante usar `Show`, e não `ShowModal`, porque quero abrir várias janelas simultaneamente.

---

## 5. Posicionamento das janelas

Quando existe apenas uma imagem:

```pascal
Frm.Position := poScreenCenter;
```

Quando existem várias imagens, quero posicioná-las no segundo monitor, centralizando e aplicando deslocamentos:

```pascal
Monitor := Screen.Monitors[1];
Frm.Position := poDesigned;
Frm.Left :=
  Monitor.Left +
  (Monitor.Width - Frm.Width) div 2 +
  (IteracaoAtual * 50);
Frm.Top :=
  Monitor.Top +
  (Monitor.Height - Frm.Height) div 2 +
  (IteracaoAtual * 50);
```

### Atenção

* É necessário verificar `Screen.MonitorCount` antes de acessar `Screen.Monitors[1]`.
* O objetivo é manter o controle sobre o monitor e a posição das janelas.

---

## 6. Tratamento de GIF

Por enquanto, GIFs não serão exibidos. O código utilizado é:

```pascal
if LowerCase(ExtractFileExt(Caminho)) = '.gif' then
  Exit;
```

A preferência é manter imagens estáticas por enquanto.

---

## 7. Leitura de arquivos

Foi criada uma ideia de unit independente para listar arquivos.

### Função

```pascal
function ListarArquivos(const Pasta: string): TStringList;
```

### Implementação

```pascal
function ListarArquivos(const Pasta: string): TStringList;
var
  SR: TSearchRec;
begin
  Result := TStringList.Create;
  if FindFirst(
    IncludeTrailingPathDelimiter(Pasta) + '*',
    faAnyFile,
    SR
  ) = 0 then
  begin
    try
      repeat
        if (SR.Attr and faDirectory) = 0 then
          Result.Add(
            IncludeTrailingPathDelimiter(Pasta) + SR.Name
          );
      until FindNext(SR) <> 0;
    finally
      FindClose(SR);
    end;
  end;
end;
```

### Quem chama a função deve liberar a lista

```pascal
Arquivos := ListarArquivos('assets');
try
  for I := 0 to Arquivos.Count - 1 do
    MostrarImagem(Arquivos[I], Arquivos.Count, I);
finally
  Arquivos.Free;
end;
```

---

## 8. Gerenciamento de memória: atenção

Existe um ponto que precisa ser tratado corretamente.

Os formulários são criados com:

```pascal
Frm := TForm.Create(nil);
```

Como utilizo `Show`, a procedure termina enquanto a janela continua aberta. Portanto, não posso simplesmente executar:

```pascal
Frm.Free;
```

logo após `Show`.

Também é necessário tomar cuidado com `OnClose`: seu evento exige um método compatível com `TCloseEvent`, que é um método de objeto (`of object`). Uma procedure global simples não pode ser atribuída diretamente a esse evento.

Uma solução futura é criar uma classe descendente de `TForm` que implemente seu próprio fechamento e liberação de memória.

> Esse ponto deve ser resolvido antes de considerar o gerenciamento de janelas concluído.

---

## 9. Compilação fora da IDE

O projeto pode ser compilado pelo terminal Linux.

### Compilação padrão

```bash
lazbuild MeuProjeto.lpi
```

### Compilação completa

```bash
lazbuild --build-all MeuProjeto.lpi
```

### Verificação

```bash
fpc -iV
lazbuild --version
```

---

## 10. Conhecimentos já estudados

Já foram abordados:

* Declaração de procedures.
* Parâmetros de procedures.
* Declaração na interface e implementação.
* Diferenças entre `const`, `var` e `out`.
* Operadores matemáticos.
* Operadores lógicos.
* Comparações.
* `if`, `else` e `else if`.
* `for`, `while` e `repeat`.
* `Exit`.
* `TStringList`.
* `FindFirst`, `FindNext` e `FindClose`.
* Criação dinâmica de componentes.
* Criação de formulários independentes.
* `Show` e `ShowModal`.
* Posicionamento de formulários.
* Múltiplos monitores.
* Compilação pelo terminal.

---

## 11. Próximas tarefas

Ordem sugerida:

1. Resolver corretamente o ciclo de vida dos formulários independentes.
2. Criar uma maneira de fechar todas as janelas abertas.
3. Garantir que nenhuma janela abra fora dos limites do monitor.
4. Implementar filtros de extensões na listagem de arquivos.
5. Implementar navegação entre imagens.
6. Implementar zoom.
7. Melhorar o tratamento de arquivos inválidos.

---

## 12. Instrução para a próxima IA

Continue o desenvolvimento a partir deste contexto.

* Não recomece o projeto do zero.
* Não substitua as decisões de arquitetura sem necessidade.
* Priorize soluções nativas do Lazarus e compatíveis com Linux.
* Explique o código de maneira didática, considerando que estou aprendendo Object Pascal.

Quando apresentar código, explique:

1. O que ele faz.
2. Por que foi utilizado.
3. Onde deve ser colocado.
4. Como chamar.
5. Cuidados com memória e ciclo de vida dos componentes.

Trabalhe passo a passo, sem antecipar funcionalidades que ainda não foram solicitadas.
