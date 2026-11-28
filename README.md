# 🖼️ Visualizador de Imagens

**Lazarus · Object Pascal · Free Pascal**

Aplicação desktop desenvolvida em Object Pascal com Lazarus e Free Pascal, voltada à visualização de múltiplas imagens em janelas independentes.

---

## 📌 Sobre o projeto

O **Visualizador de Imagens** é um projeto desenvolvido em Object Pascal, utilizando a IDE Lazarus e o compilador Free Pascal (FPC), com foco em ambientes Linux.

O objetivo é criar um visualizador capaz de abrir múltiplas imagens simultaneamente, utilizando formulários criados dinamicamente durante a execução da aplicação.

O projeto prioriza o uso de componentes nativos do Lazarus, evitando dependências externas desnecessárias e mantendo uma estrutura simples, modular e reutilizável.

---

## 🛠️ Tecnologias utilizadas

| Tecnologia | Finalidade |
| :--- | :--- |
| **Object Pascal** | Linguagem de programação |
| **Lazarus IDE** | Ambiente de desenvolvimento |
| **Free Pascal Compiler (FPC)** | Compilação do projeto |
| **Linux** | Sistema operacional |
| **LCL** | Biblioteca de componentes visuais |

---

## 📁 Estrutura do projeto

```text
MeuProjeto/
│
├── MeuProjeto.lpi
├── MeuProjeto.lpr
│
├── unit1.pas
├── unit1.lfm
│
├── Visualizador.pas
│
└── assets/
    ├── logo.png
    ├── imagem1.png
    └── imagem2.jpg
```

### Organização das Units

* **`unit1.pas`**
  * Unidade principal da aplicação.
  * Responsável pela interface inicial e integração das funcionalidades.
* **`Visualizador.pas`**
  * Responsável pela criação e exibição das janelas de imagens.
  * Centraliza a lógica de visualização independente.
* **`assets/`**
  * Diretório destinado aos arquivos de imagem utilizados pelo projeto.

---

## 🧩 Unit: `Visualizador`

A unit `Visualizador` é responsável por abrir imagens em janelas independentes, permitindo a exibição simultânea de diversos arquivos.

### Interface pública

```pascal
procedure MostrarImagem(
  const Caminho: string;
  QuantidadeTotal, IteracaoAtual: integer
);
```

### Parâmetros

| Parâmetro | Descrição |
| :--- | :--- |
| `Caminho` | Caminho do arquivo de imagem. |
| `QuantidadeTotal` | Quantidade total de imagens. |
| `IteracaoAtual` | Índice da imagem atual. |

### Funcionamento

A implementação utiliza criação dinâmica de componentes em tempo de execução.

**Principais operações:**
1. Criação dinâmica de formulários com `TForm.Create(nil)`.
2. Criação dinâmica de imagens com `TImage.Create(Frm)`.
3. Carregamento dos arquivos através de `Picture.LoadFromFile`.
4. Dimensionamento automático conforme as dimensões da imagem original.
5. Abertura de múltiplas janelas utilizando `Show`.
6. Posicionamento das janelas de acordo com as dimensões do monitor.
7. Identificação de arquivos GIF por meio da extensão.

### Componentes utilizados

| Componente | Finalidade |
| :--- | :--- |
| `TForm` | Criação de janelas independentes. |
| `TImage` | Exibição das imagens. |
| `TMonitor` | Obtenção de informações do monitor. |
| `TStringList` | Armazenamento e organização de arquivos. |
| `TTimer` | Disponível para futuras funcionalidades. |

---

## 📚 Conceitos e recursos estudados

Durante o desenvolvimento, são explorados diversos recursos da linguagem Object Pascal e da biblioteca LCL.

### Fundamentos da linguagem
* Procedimentos e funções com parâmetros.
* Parâmetros `const`, `var` e `out`.
* Estruturas condicionais `if`, `else if` e `else`.
* Laços de repetição `for`, `while` e `repeat`.
* Operadores matemáticos, lógicos e relacionais.

### Manipulação de arquivos
* Leitura de diretórios com `FindFirst` e `FindNext`.
* Obtenção e manipulação de caminhos.
* Carregamento de imagens externas.

### Programação visual
* Criação dinâmica de componentes.
* Gerenciamento de memória.
* Posicionamento de formulários.
* Utilização de múltiplos monitores.

---

## 🖼️ Diretório de imagens

Os arquivos utilizados pelo visualizador ficam organizados no diretório `assets/`.

### Carregamento de uma imagem

```pascal
Img.Picture.LoadFromFile('assets/logo.png');
```

### Obtendo um caminho relativo ao executável

Para evitar problemas com caminhos relativos ao diretório de execução, é possível utilizar `ExtractFilePath`:

```pascal
IncludeTrailingPathDelimiter(
  ExtractFilePath(ParamStr(0))
) + 'assets/logo.png';
```

> Essa abordagem permite localizar os arquivos a partir do diretório onde o executável está localizado.

---

## ⚙️ Compilação e execução

O projeto pode ser compilado diretamente pela IDE Lazarus ou através do terminal Linux.

### 1. Pelo Lazarus IDE

1. Abra o arquivo `MeuProjeto.lpi`.
2. Aguarde o carregamento do projeto.
3. Utilize a opção de compilação da IDE (`Ctrl + F9`).
4. Execute a aplicação (`F9`).

### 2. Pelo terminal Linux

**Instalação das ferramentas:**
```bash
sudo apt install lazarus
```

**Verificação das versões:**
```bash
fpc -iV
lazbuild --version
```

**Compilação do projeto:**
```bash
lazbuild MeuProjeto.lpi
```

**Compilação completa (rebuild):**
```bash
lazbuild --build-all MeuProjeto.lpi
```

---

## 🚀 Objetivos futuros

Funcionalidades planejadas para as próximas versões:

- [ ] Fechamento automático e seguro das janelas.
- [ ] Gerenciamento centralizado das janelas abertas.
- [ ] Melhorias no posicionamento em múltiplos monitores.
- [ ] Navegação entre imagens.
- [ ] Implementação de zoom.
- [ ] Redimensionamento proporcional.
- [ ] Suporte a mais formatos de imagem.
- [ ] Melhor tratamento de erros.
- [ ] Configurações personalizadas de visualização.

---

## 💡 Filosofia do projeto

O desenvolvimento segue alguns princípios fundamentais:

| Princípio | Descrição |
| :--- | :--- |
| **Componentes nativos** | Priorizar os recursos disponíveis no Lazarus. |
| **Modularidade** | Organizar o código em Units independentes. |
| **Reutilização** | Evitar duplicação desnecessária de código. |
| **Simplicidade** | Manter uma implementação clara e objetiva. |
| **Baixa dependência** | Evitar bibliotecas externas desnecessárias. |
| **Compatibilidade** | Priorizar o funcionamento em ambientes Linux. |

---

*Desenvolvido com Object Pascal, Lazarus e Free Pascal Compiler.*  
*Projeto em desenvolvimento.* 🚧
