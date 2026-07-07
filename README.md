
# Fluxa Breakout 

[🇧🇷 Português](#português) | [🇺🇸 English](#english)

---

## 🇧🇷 Português

Um clone clássico do Breakout desenvolvido inteiramente em **[Fluxa-lang](https://github.com/RodBarenco/fluxa-lang)**. 

Este projeto demonstra as capacidades do Fluxa para desenvolvimento de jogos 2D e manipulação de banco de dados, utilizando os módulos `std.graph` (via Raylib) para renderização e `std.sqlite` para o sistema de persistência de recordes (Top 5 Highscores).

### Pré-requisitos

Para que o script de automação consiga baixar e compilar o runtime do Fluxa adequadamente, você precisará ter as seguintes ferramentas instaladas no seu sistema:

* **Python 3** (necessário para os scripts de build do Fluxa)
* **Raylib** (biblioteca gráfica)
* **Git** e **Make** (para gerenciar o download e a compilação)
* **Compilador C** (GCC ou Clang) e **SQLite3 dev libs**

#### Instalação de Dependências (Ubuntu / Debian)

Você pode instalar tudo o que precisa rapidamente rodando:

```bash
make setup-linux

```

*(Ou instale pacotes equivalentes via `brew` no macOS ou `pacman` no Arch).*

### Como Jogar

Você não precisa instalar o Fluxa globalmente. O projeto já inclui uma automação que baixa a versão mais recente da linguagem e a compila para rodar o jogo com um único comando.

Basta abrir o terminal na pasta do projeto e rodar:

```bash
make run

```

O script irá:

1. Clonar o repositório oficial do Fluxa-lang.
2. Compilar o interpretador habilitando o motor gráfico (`FLUXA_GRAPH_RAYLIB=1`).
3. Iniciar o jogo automaticamente.

### Controles

* **Seta para a Esquerda / Seta para a Direita**: Movem a raquete.
* **Barra de Espaço**: Inicia a partida ou reinicia após o Game Over.

### Estrutura do Projeto

* `breakout.flx` - Código fonte principal contendo o loop do jogo, física, e o bloco de persistência `ScoreBoard`.
* `scores.db` - Banco de dados SQLite gerado automaticamente na primeira execução para salvar seus recordes.
* `Makefile` - Script de automação de build e execução.

---

## 🇺🇸 English

A classic Breakout clone developed entirely in **[Fluxa-lang](https://github.com/RodBarenco/fluxa-lang)**.

This project demonstrates Fluxa's capabilities for 2D game development and database manipulation, using the `std.graph` (via Raylib) module for rendering and `std.sqlite` for the high score persistence system (Top 5 Highscores).

### Prerequisites

For the automation script to properly download and compile the Fluxa runtime, you will need the following tools installed on your system:

* **Python 3** (required for Fluxa's build scripts)
* **Raylib** (graphics library)
* **Git** and **Make** (to manage downloading and compiling)
* **C Compiler** (GCC or Clang) and **SQLite3 dev libs**

#### Dependencies Installation (Ubuntu / Debian)

You can quickly install everything you need by running:

```bash
make setup-linux

```

*(Or install equivalent packages via `brew` on macOS or `pacman` on Arch).*

### How to Play

You don't need to install Fluxa globally. The project includes an automation script that downloads the latest version of the language and compiles it to run the game with a single command.

Just open the terminal in the project folder and run:

```bash
make run

```

The script will:

1. Clone the official Fluxa-lang repository.
2. Compile the interpreter with the graphics engine enabled (`FLUXA_GRAPH_RAYLIB=1`).
3. Start the game automatically.

### Controls

* **Left Arrow / Right Arrow**: Move the paddle.
* **Spacebar**: Start the game or restart after Game Over.

### Project Structure

* `breakout.flx` - Main source code containing the game loop, physics, and the `ScoreBoard` persistence block.
* `scores.db` - SQLite database automatically generated on the first run to save your high scores.
* `Makefile` - Automation script for building and running.

```

```