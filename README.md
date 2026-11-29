# 🖼️ Visualizador de Imagens

**Lazarus · Object Pascal · Free Pascal**

Aplicação desktop desenvolvida em Object Pascal com Lazarus e Free Pascal, voltada à visualização de múltiplas imagens em janelas independentes.

--- 

<div align="center">
  <img width="500em" src="./material/exibe-v1.gif">
</div>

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
viewer/
├── viewer.lpi
├── viewer.lpr
├── viewer.lps
├── unit1.pas
├── unit1.lfm
├── viewer.res
├── viewer.ico
├── README.md
├── manual_clean.txt
├── .gitignore
├── assets/
│   ├── frieren.jpg
│   └── marin.jpg
├── assets_gif/
│   └── frame_0001.png ... frame_0010.png
├── backup/
├── dll_simulation/
│   ├── visualizar_imagens_comuns/
│   │   └── visualizador.pas
│   └── visualizar_imagens_gif/
│       └── visualizador.pas
├── IA/
│   └── CONTEXTO_IA.md
├── icons/
├── images_principal/
│   └── logo.jpg
├── lib/
│   └── x86_64-linux/
└── viewer.app/
```

### Organização dos arquivos

* **`unit1.pas` / `unit1.lfm`**
  * Unidade e formulário principal da aplicação.
  * Responsáveis pela interface inicial e integração das funcionalidades.
* **`dll_simulation/`**
  * Diretório destinado às implementações de visualização de imagens comuns e GIF.
  * Separa as implementações utilizadas nas simulações de funcionalidades.
* **`assets/` e `images_principal/`**
  * Diretórios com arquivos de imagem utilizados no projeto.
  * Contêm imagens como `frieren.jpg`, `marin.jpg` e `logo.jpg`.
* **`assets_gif/`**
  * Diretório com imagens utilizadas na composição de animações e testes relacionados a GIF.
* **`IA/`**
  * Contém arquivos de contexto e documentação de apoio ao desenvolvimento.

---

## ⚙️ Compilação e execução

O projeto pode ser compilado diretamente pela IDE Lazarus ou através do terminal Linux.

### 1. Pelo Lazarus IDE

1. Abra o arquivo `viewer.lpi`.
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
lazbuild viewer.lpi
```

**Compilação completa (rebuild):**

```bash
lazbuild --build-all viewer.lpi
```

---

## 🚀 Objetivos futuros

Funcionalidades planejadas na ordem definida para o projeto:

* Resolver corretamente o ciclo de vida dos formulários independentes.
* Criar uma maneira de fechar todas as janelas abertas.
* Garantir que nenhuma janela abra fora dos limites do monitor.
* Implementar filtros de extensões na listagem de arquivos.
* Implementar navegação entre imagens.
* Implementar zoom.
* Melhorar o tratamento de arquivos inválidos.

---

## 💡 Filosofia do projeto

O desenvolvimento segue alguns princípios fundamentais:

| Princípio | Descrição |
| :--- | :--- |
| **Componentes nativos** | Priorizar os recursos disponíveis no Lazarus. |
| **Modularidade** | Organizar o código em Units independentes e comunicar via parâmetros. |
| **Reutilização** | Evitar duplicação desnecessária de código. |
| **Simplicidade** | Manter uma implementação clara e objetiva, sem arquitetura complexa desnecessária. |
| **Baixa dependência** | Evitar bibliotecas externas desnecessárias. |
| **Compatibilidade** | Priorizar o funcionamento em ambientes Linux e respeitar o código existente. |

---

Desenvolvido com Object Pascal, Lazarus e Free Pascal.

Projeto em desenvolvimento. 🚧
