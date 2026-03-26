# 📘 Manual de Uso — Chatbot Jogo da Velha em Prolog

> **Versão:** 1.0  
> **Última atualização:** Março de 2026  
> **Projeto acadêmico — Engenharia da Computação**

---

## Sumário

1. [Introdução](#1-introdução)
2. [Requisitos do Sistema](#2-requisitos-do-sistema)
3. [Instalação e Configuração](#3-instalação-e-configuração)
4. [Como Executar o Programa](#4-como-executar-o-programa)
5. [Menu Principal](#5-menu-principal)
6. [Modo Aconselhamento](#6-modo-aconselhamento)
7. [Modo Jogo](#7-modo-jogo)
8. [Ajuda e Instruções (Menu 3)](#8-ajuda-e-instruções-menu-3)
9. [Exemplos Completos de Uso](#9-exemplos-completos-de-uso)
10. [Solução de Problemas Comuns](#10-solução-de-problemas-comuns)
11. [Glossário de Termos](#11-glossário-de-termos)

---

## 1. Introdução

O **Chatbot Jogo da Velha** é um assistente inteligente desenvolvido em **SWI-Prolog** que oferece duas funcionalidades principais:

- **Modo Aconselhamento:** Você informa o estado atual de uma partida de jogo da velha e o chatbot sugere a melhor jogada possível, explicando a razão estratégica por trás da sugestão.
- **Modo Jogo:** Você joga como **X** contra o chatbot (**O**) em uma partida interativa completa no terminal.

O projeto foi desenvolvido com arquitetura modular, separando responsabilidades em cinco arquivos Prolog:

| Arquivo | Responsabilidade |
|---|---|
| `main.pl` | Ponto de entrada, carrega todos os módulos |
| `tabuleiro.pl` | Lógica do jogo (tabuleiro, vitória, empate) |
| `ia.pl` | Inteligência artificial e heurísticas |
| `interface.pl` | Interface ASCII (menus, exibição visual) |
| `chatbot.pl` | Fluxo de controle e modos de operação |

---

## 2. Requisitos do Sistema

### Requisito obrigatório

| Software | Versão mínima | Download |
|---|---|---|
| **SWI-Prolog** | 8.0 ou superior | [swi-prolog.org/download](https://www.swi-prolog.org/download/stable) |

### Sistemas operacionais compatíveis

- Linux (Ubuntu, Debian, Fedora, etc.)
- macOS
- Windows 10/11

### Verificando se o SWI-Prolog está instalado

Abra o terminal e digite:

```bash
swipl --version
```

Saída esperada (exemplo):

```
SWI-Prolog version 9.0.4 for x86_64-linux
```

Se o comando não for reconhecido, siga as instruções de instalação abaixo.

---

## 3. Instalação e Configuração

### 3.1 Instalando o SWI-Prolog

#### Ubuntu / Debian

```bash
sudo apt update
sudo apt install swi-prolog
```

#### Fedora / RHEL

```bash
sudo dnf install pl
```

#### macOS (com Homebrew)

```bash
brew install swi-prolog
```

#### Windows

1. Acesse [swi-prolog.org/download/stable](https://www.swi-prolog.org/download/stable)
2. Baixe o instalador `.exe` para Windows (64-bit)
3. Execute o instalador e siga as instruções
4. Marque a opção **"Adicionar ao PATH"** durante a instalação

### 3.2 Obtendo os arquivos do projeto

Certifique-se de que todos os cinco arquivos `.pl` estejam no mesmo diretório:

```
chatbot_jogo_velha/
├── main.pl
├── tabuleiro.pl
├── ia.pl
├── interface.pl
└── chatbot.pl
```

> ⚠️ **Importante:** Todos os arquivos devem estar **no mesmo diretório**. O arquivo `main.pl` carrega os demais módulos usando caminhos relativos.

---

## 4. Como Executar o Programa

### Opção 1: Modo Interativo (recomendado para iniciantes)

```bash
cd chatbot_jogo_velha/
swipl main.pl
```

Dentro do console Prolog, digite:

```prolog
?- main.
```

### Opção 2: Execução Direta (uma linha)

```bash
cd chatbot_jogo_velha/
swipl -g main -t halt main.pl
```

Nesta opção o programa inicia automaticamente e, ao encerrar, volta ao terminal do sistema operacional.

### O que você verá ao iniciar

```
============================================
     CHATBOT - JOGO DA VELHA
     Seu assistente inteligente!
============================================
  Projeto de Engenharia da Computacao
============================================
```

Em seguida, o menu principal será exibido.

---

## 5. Menu Principal

Após a tela de boas-vindas, o chatbot apresenta o seguinte menu:

```
============================================
           MENU PRINCIPAL
============================================
  1 - Modo Aconselhamento
      (Eu sugiro a melhor jogada!)

  2 - Modo Jogo
      (Jogue contra mim!)

  3 - Ajuda / Instrucoes

  4 - Sair
============================================

  Escolha uma opcao: _
```

| Opção | Ação |
|---|---|
| `1` | Entra no **Modo Aconselhamento** |
| `2` | Entra no **Modo Jogo** |
| `3` | Exibe instruções detalhadas |
| `4` | Encerra o programa |

Digite o número da opção desejada e pressione **Enter**.

---

## 6. Modo Aconselhamento

### 6.1 O que é?

No Modo Aconselhamento, você descreve o estado atual de um tabuleiro de jogo da velha e o chatbot analisa a situação, indicando:

- **A melhor jogada** (posição numérica)
- **A razão estratégica** (explicação textual)
- **Uma visualização** de como ficaria o tabuleiro após a jogada sugerida

### 6.2 Como informar o tabuleiro

Ao entrar no modo, o chatbot solicita que você informe o conteúdo de cada uma das 9 posições, uma por uma:

```
  Informe o estado de cada posicao:
  Use: x, o, ou v (vazio)
  Digite "voltar" para retornar ao menu.

     1 | 2 | 3
    -----------
     4 | 5 | 6
    -----------
     7 | 8 | 9

  Posicao 1: _
  Posicao 2: _
  ...
  Posicao 9: _
```

#### Valores aceitos para cada posição

| Entrada | Significado |
|---|---|
| `x` | Jogador X ocupa essa posição |
| `o` ou `0` (zero) | Jogador O ocupa essa posição |
| `v` ou *Enter vazio* | Posição vazia |
| `voltar` | Cancela e retorna ao menu principal |

> 💡 **Dica:** Pressionar Enter sem digitar nada é equivalente a informar `v` (vazio).

### 6.3 Interpretando a sugestão

Após informar o tabuleiro completo, o chatbot exibe:

1. O tabuleiro que você informou
2. De quem é a vez (com base na contagem de peças)
3. A sugestão de jogada com explicação
4. Como ficaria o tabuleiro após a jogada

#### Exemplo de saída

```
       Tabuleiro Atual
     -----------------
     |  X  |  2  |  O  |
     -----------------
     |  4  |  X  |  6  |
     -----------------
     |  O  |  8  |  9  |
     -----------------

  E a vez de: x

--------------------------------------------
  >> SUGESTAO: Jogue na posicao 9
  >> Motivo: Jogar aqui garante a vitoria! Voce completa uma linha/coluna/diagonal.
--------------------------------------------

  Como ficaria o tabuleiro:
       Tabuleiro Atual
     -----------------
     |  X  |  2  |  O  |
     -----------------
     |  4  |  X  |  6  |
     -----------------
     |  O  |  8  |  X  |
     -----------------
```

### 6.4 Tipos de explicação

O chatbot usa uma das seguintes explicações, dependendo da situação:

| Explicação | Situação |
|---|---|
| *"Jogar aqui garante a vitoria!"* | Existe uma jogada que completa 3 em linha |
| *"Jogada de bloqueio! O oponente venceria..."* | O oponente venceria no próximo turno se não for bloqueado |
| *"O centro e a melhor posicao estrategica."* | O centro (posição 5) está livre |
| *"Cantos sao boas posicoes estrategicas."* | Um canto está disponível |
| *"Jogada na borda."* | Só restam bordas |
| *"Unica posicao disponivel."* | Apenas uma casa vazia |

### 6.5 Tabuleiros já finalizados

Se o tabuleiro informado já tiver um vencedor ou estiver empatado, o chatbot informa:

```
  >> Este jogo ja terminou: X venceu!
```

```
  >> Este jogo ja terminou em empate!
```

### 6.6 Continuar ou sair

Após cada análise, o chatbot pergunta:

```
  Deseja analisar outro tabuleiro? (s/n): _
```

- `s` ou `sim` → nova análise
- `n` ou qualquer outra coisa → volta ao menu principal

---

## 7. Modo Jogo

### 7.1 O que é?

No Modo Jogo, você joga uma partida completa de jogo da velha **contra o chatbot**:

- **Você** joga como **X** (sempre começa)
- **Chatbot** joga como **O**

### 7.2 Início da partida

Ao selecionar a opção 2, o chatbot exibe o tabuleiro vazio:

```
============================================
          MODO JOGO
     Voce (X) vs Chatbot (O)
============================================
  Voce comeca! Boa sorte!

       Tabuleiro Atual
     -----------------
     |  1  |  2  |  3  |
     -----------------
     |  4  |  5  |  6  |
     -----------------
     |  7  |  8  |  9  |
     -----------------
```

Os números de 1 a 9 representam posições vazias onde você pode jogar.

### 7.3 Fazendo sua jogada

Na sua vez, o chatbot solicita:

```
  --- Sua vez (X) ---
  (Digite "sair" para desistir)
  Sua jogada (1-9): _
```

- Digite um número de **1 a 9** correspondente à posição desejada
- A posição deve estar **vazia** (mostrada como número no tabuleiro)
- Digite `sair` ou `desistir` para abandonar a partida

### 7.4 Jogada do chatbot

Após sua jogada, o chatbot "pensa" e realiza sua jogada:

```
  --- Minha vez (O) ---
  Pensando...
  Eu jogo na posicao 5!

       Tabuleiro Atual
     -----------------
     |  X  |  2  |  3  |
     -----------------
     |  4  |  O  |  6  |
     -----------------
     |  7  |  8  |  9  |
     -----------------
```

### 7.5 Tratamento de erros durante o jogo

| Situação | Mensagem |
|---|---|
| Número fora de 1-9 | `[ERRO] Posicao invalida! Digite um numero de 1 a 9.` |
| Posição já ocupada | `[ERRO] Essa posicao ja esta ocupada! Escolha outra.` |
| Texto não numérico | `[ERRO] Posicao invalida! Digite um numero de 1 a 9.` |

Em todos os casos, o chatbot solicita a jogada novamente.

### 7.6 Fim da partida

A partida termina quando:

- **Alguém vence** (3 em linha, coluna ou diagonal)
- **Empate** (todas as posições preenchidas sem vencedor)
- **Desistência** (jogador digita `sair`)

#### Mensagens de fim de jogo

**Vitória do jogador:**
```
  ***********************************
  *   PARABENS! VOCE VENCEU! (X)   *
  ***********************************
```

**Vitória do chatbot:**
```
  ***********************************
  *   EU VENCI! (O) Boa partida!    *
  ***********************************
```

**Empate:**
```
  ***********************************
  *   EMPATE! Que jogo acirrado!    *
  ***********************************
```

### 7.7 Jogar novamente

Após o término, o chatbot pergunta:

```
  Deseja jogar novamente? (s/n): _
```

- `s` → inicia nova partida
- `n` → volta ao menu principal

---

## 8. Ajuda e Instruções (Menu 3)

A opção 3 do menu principal exibe um guia rápido dentro do próprio programa, contendo:

- Regras básicas do jogo da velha
- Mapa das posições do tabuleiro
- Explicação resumida de cada modo
- Dicas de estratégia (centro, cantos, bifurcações)

Pressione **Enter** para retornar ao menu principal após ler.

---

## 9. Exemplos Completos de Uso

### Exemplo 1: Aconselhamento — Detectando vitória iminente

**Cenário:** Você está jogando como X e precisa decidir onde jogar.

```
  Posicao 1: x
  Posicao 2: o
  Posicao 3: x
  Posicao 4: v
  Posicao 5: o
  Posicao 6: v
  Posicao 7: v
  Posicao 8: v
  Posicao 9: v
```

**Tabuleiro informado:**
```
     -----------------
     |  X  |  O  |  X  |
     -----------------
     |  4  |  O  |  6  |
     -----------------
     |  7  |  8  |  9  |
     -----------------
```

**Resposta do chatbot:**
```
  E a vez de: x

--------------------------------------------
  >> SUGESTAO: Jogue na posicao 8
  >> Motivo: Jogada de bloqueio! O oponente venceria se voce nao jogasse aqui.
--------------------------------------------
```

> O chatbot detectou que O poderia vencer com a sequência 2-5-8 e recomendou bloquear.

---

### Exemplo 2: Aconselhamento — Sugestão de abertura

**Cenário:** Tabuleiro vazio, primeira jogada.

```
  Posicao 1: v
  Posicao 2: v
  ...
  Posicao 9: v
```

**Resposta do chatbot:**
```
  E a vez de: x

--------------------------------------------
  >> SUGESTAO: Jogue na posicao 5
  >> Motivo: O centro e a melhor posicao estrategica. Controla mais combinacoes.
--------------------------------------------
```

---

### Exemplo 3: Partida completa no Modo Jogo

```
  --- Sua vez (X) ---
  Sua jogada (1-9): 5          ← Jogador escolhe o centro

       Tabuleiro Atual
     -----------------
     |  1  |  2  |  3  |
     -----------------
     |  4  |  X  |  6  |
     -----------------
     |  7  |  8  |  9  |
     -----------------

  --- Minha vez (O) ---
  Pensando...
  Eu jogo na posicao 1!

       Tabuleiro Atual
     -----------------
     |  O  |  2  |  3  |
     -----------------
     |  4  |  X  |  6  |
     -----------------
     |  7  |  8  |  9  |
     -----------------

  --- Sua vez (X) ---
  Sua jogada (1-9): 9          ← Jogador joga no canto oposto

       Tabuleiro Atual
     -----------------
     |  O  |  2  |  3  |
     -----------------
     |  4  |  X  |  6  |
     -----------------
     |  7  |  8  |  X  |
     -----------------

  --- Minha vez (O) ---
  Pensando...
  Eu jogo na posicao 3!         ← Chatbot bloqueia diagonal

  ...  (partida continua)
```

---

## 10. Solução de Problemas Comuns

### ❌ Erro: `swipl: command not found`

**Causa:** SWI-Prolog não está instalado ou não está no PATH.

**Solução:**
```bash
# Ubuntu/Debian
sudo apt install swi-prolog

# Verificar
swipl --version
```

No Windows, reinstale marcando a opção "Adicionar ao PATH".

---

### ❌ Erro: `ERROR: source_sink 'tabuleiro' does not exist`

**Causa:** O arquivo `main.pl` não está no mesmo diretório que os demais módulos.

**Solução:** Certifique-se de estar no diretório correto:
```bash
cd chatbot_jogo_velha/
ls *.pl
# Deve listar: main.pl  tabuleiro.pl  ia.pl  interface.pl  chatbot.pl
swipl main.pl
```

---

### ❌ O programa inicia mas não aparece o menu

**Causa:** Você abriu o console interativo mas não chamou o predicado `main`.

**Solução:** Após o prompt `?-`, digite:
```prolog
?- main.
```

Ou use a execução direta:
```bash
swipl -g main -t halt main.pl
```

---

### ❌ Caracteres estranhos no terminal (ex: `[2J`)

**Causa:** O terminal não suporta códigos ANSI de limpeza de tela.

**Solução:** Isso é apenas cosmético e não afeta o funcionamento. Use um terminal moderno (GNOME Terminal, iTerm2, Windows Terminal) para melhor compatibilidade.

---

### ❌ O chatbot aceita `0` (zero) como jogada de O

**Isso é intencional!** O programa interpreta `0` como `o` para facilitar a entrada de dados, já que zero e a letra O são visualmente semelhantes.

---

### ❌ O programa trava após digitar uma jogada

**Causa:** Possível problema com buffer de entrada.

**Solução:** Pressione **Enter** novamente. Se persistir, encerre com `Ctrl+C` e reinicie.

---

### ❌ Quero encerrar o programa a qualquer momento

- No menu principal: digite `4`
- Durante o jogo: digite `sair`
- No aconselhamento: digite `voltar`
- Em qualquer momento: pressione `Ctrl+C` e depois `a` (abort)

---

## 11. Glossário de Termos

| Termo | Definição |
|---|---|
| **SWI-Prolog** | Implementação de código aberto da linguagem de programação Prolog, usada para programação lógica e inteligência artificial. |
| **Tabuleiro** | Grade 3×3 onde o jogo da velha é jogado. Representado internamente como uma lista de 9 elementos. |
| **Posição** | Cada uma das 9 casas do tabuleiro, numeradas de 1 a 9. |
| **X** | Marca do jogador humano. Sempre joga primeiro. |
| **O** | Marca do chatbot (computador). |
| **v (vazio)** | Indica que uma posição do tabuleiro está desocupada. |
| **Heurística** | Regra prática usada pela IA para tomar decisões sem explorar todas as possibilidades. |
| **Combinação vencedora** | Conjunto de 3 posições que, se preenchidas pelo mesmo jogador, configuram vitória (ex: 1-2-3, 1-5-9). |
| **Vitória** | Condição alcançada quando um jogador preenche uma combinação vencedora completa. |
| **Empate** | Condição em que o tabuleiro está cheio e nenhum jogador completou uma combinação vencedora. |
| **Bloqueio** | Jogada defensiva que impede o oponente de vencer no turno seguinte. |
| **Centro** | Posição 5 do tabuleiro (casa central). Considerada a melhor posição estratégica. |
| **Canto** | Posições 1, 3, 7 e 9 (vértices do tabuleiro). Segunda melhor categoria de posição. |
| **Borda** | Posições 2, 4, 6 e 8 (lados do tabuleiro). Posições menos estratégicas. |
| **Canto oposto** | Canto diagonalmente oposto a outro (1↔9, 3↔7). A IA tenta ocupar cantos opostos aos do adversário. |
| **Bifurcação** | Situação em que um jogador cria duas ameaças simultâneas, garantindo vitória. |
| **Ameaça** | Combinação vencedora onde o jogador tem pelo menos uma peça e o oponente não tem nenhuma. |
| **Minimax** | Algoritmo de busca em árvore para jogos. Possível expansão futura do projeto. |
| **Poda Alpha-Beta** | Otimização do Minimax que descarta ramos irrelevantes da árvore de busca. |
| **Predicado** | Unidade fundamental de programa em Prolog. Funciona como uma função ou regra lógica. |
| **Backtracking** | Mecanismo do Prolog que permite voltar e tentar alternativas quando uma tentativa falha. |
| **Arte ASCII** | Representação gráfica usando apenas caracteres de texto. Usada na interface do chatbot. |

---

> 📝 **Nota:** Este manual refere-se à versão 1.0 do projeto. Expansões futuras (Minimax, outros jogos, interface gráfica) poderão exigir atualizações nesta documentação.
