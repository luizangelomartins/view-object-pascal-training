Visualizador de Imagens — Lazarus / Object Pascal
Sobre o projeto

Projeto desenvolvido em Object Pascal utilizando Lazarus e Free Pascal, no Linux.

O objetivo é criar um visualizador de imagens capaz de abrir múltiplas imagens simultaneamente, utilizando formulários criados dinamicamente em tempo de execução.

O projeto prioriza componentes nativos do Lazarus, sem dependências externas desnecessárias.

Tecnologias
Object Pascal
Lazarus IDE
Free Pascal Compiler (FPC)
Linux
LCL (Lazarus Component Library)
Estrutura do projeto
text
MeuProjeto/
├── MeuProjeto.lpi
├── MeuProjeto.lpr
├── unit1.pas
├── unit1.lfm
├── Visualizador.pas
└── assets/
    ├── logo.png
    ├── imagem1.png
    └── imagem2.jpg

Organização
Unit Visualizador

Responsável por abrir imagens em janelas independentes.

Interface pública:

pascal
procedure MostrarImagem(
  const Caminho: string;
  QuantidadeTotal, IteracaoAtual: integer
);


Parâmetros:

Parâmetro	Descrição
Caminho	Caminho da imagem
QuantidadeTotal	Quantidade total de imagens
IteracaoAtual	Índice da imagem atual
Funcionamento
Criação dinâmica de formulários com TForm.Create(nil).
Criação dinâmica de imagens com TImage.Create(Frm).
Carregamento de imagens com Picture.LoadFromFile.
Dimensionamento automático conforme a imagem original.
Abertura de múltiplas janelas usando Show.
Posicionamento das janelas conforme o monitor.
Identificação de arquivos GIF pela extensão.
Componentes utilizados
Componente	Finalidade
TForm	Janela independente
TImage	Exibição de imagens
TMonitor	Informações do monitor
TStringList	Lista de arquivos
TTimer	Disponível para futuras funcionalidades
Recursos estudados
Procedimentos e funções com parâmetros.
Parâmetros const, var e out.
Estruturas if, else if e else.
Loops for, while e repeat.
Operadores matemáticos, lógicos e relacionais.
Leitura de diretórios com FindFirst e FindNext.
Criação dinâmica de componentes.
Gerenciamento de memória.
Posicionamento de formulários.
Utilização de múltiplos monitores.
Diretório de imagens

As imagens ficam organizadas em assets/.

Exemplo de carregamento:

pascal
Img.Picture.LoadFromFile('assets/logo.png');


Para obter um caminho baseado no executável:

pascal
IncludeTrailingPathDelimiter(
  ExtractFilePath(ParamStr(0))
) + 'assets/logo.png';

Compilação
Pelo Lazarus

Abrir o arquivo .lpi e compilar normalmente.

Pelo terminal Linux

Instalar as ferramentas necessárias:

bash
sudo apt install lazarus


Verificar:

bash
fpc -iV
lazbuild --version


Compilar:

bash
lazbuild MeuProjeto.lpi


Compilação completa:

bash
lazbuild --build-all MeuProjeto.lpi

Objetivos futuros
Implementar fechamento automático e seguro das janelas.
Criar gerenciamento centralizado das janelas abertas.
Melhorar o posicionamento em múltiplos monitores.
Implementar navegação entre imagens.
Implementar zoom.
Implementar redimensionamento proporcional.
Adicionar suporte a mais formatos de imagem.
Melhorar o tratamento de erros.
Criar configurações de visualização.
Filosofia do projeto

Priorizar:

Componentes nativos do Lazarus.
Código organizado em units independentes.
Reutilização de código.
Baixa dependência de bibliotecas externas.
Compatibilidade com Linux.
