# Chatbot Jogo da Velha em Prolog
## Apresentação do Projeto

---

<!-- ====================================================================== -->

## Slide 1 — Título

```
╔══════════════════════════════════════════════════════════════╗
║                                                              ║
║            CHATBOT — JOGO DA VELHA EM PROLOG                ║
║                                                              ║
║          Um Assistente Inteligente para o Jogo da Velha      ║
║                                                              ║
║   ┌───┬───┬───┐                                              ║
║   │ X │   │ O │   Programação Lógica aplicada a jogos        ║
║   ├───┼───┼───┤                                              ║
║   │   │ X │   │   Inteligência Artificial com heurísticas    ║
║   ├───┼───┼───┤                                              ║
║   │ O │   │ X │   Interface ASCII interativa                 ║
║   └───┴───┴───┘                                              ║
║                                                              ║
║   Projeto Acadêmico — Engenharia da Computação               ║
║                                                              ║
╚══════════════════════════════════════════════════════════════╝
```

---

<!-- ====================================================================== -->

## Slide 2 — Introdução e Motivação

### Por que um chatbot em Prolog para Jogo da Velha?

**Contexto acadêmico:**
- A disciplina de Inteligência Artificial explora paradigmas alternativos de programação
- Prolog é a linguagem referência para **programação lógica** e **sistemas especialistas**

**Motivação:**
- O jogo da velha é um domínio simples, porém rico para explorar conceitos de IA
- Permite demonstrar **tomada de decisão**, **heurísticas** e **representação de conhecimento**
- O formato de chatbot incentiva a interação natural com o usuário

**Por que Prolog?**
| Característica | Benefício |
|---|---|
| Programação declarativa | Foco no *quê* resolver, não no *como* |
| Backtracking nativo | Busca automática de soluções |
| Unificação de padrões | Representação elegante de regras do jogo |
| Base de conhecimento | Heurísticas como fatos e regras lógicas |

> *"Prolog nos permite expressar a lógica do jogo de forma quase idêntica à sua descrição formal."*

---

<!-- ====================================================================== -->

## Slide 3 — Objetivos do Projeto

### Objetivo Geral

Desenvolver um **chatbot interativo** em SWI-Prolog capaz de **jogar** e **aconselhar** jogadas no jogo da velha, utilizando heurísticas de inteligência artificial.

### Objetivos Específicos

```
 ✅  1. Modelar a lógica completa do jogo da velha em Prolog
         (tabuleiro, vitória, empate, validação de jogadas)

 ✅  2. Implementar um sistema de IA baseado em heurísticas
         (prioridades estratégicas para escolha de jogadas)

 ✅  3. Criar uma interface ASCII amigável no terminal
         (menus, tabuleiro visual, mensagens de feedback)

 ✅  4. Oferecer dois modos de operação:
         • Aconselhamento: análise e sugestão com explicação
         • Jogo: partida interativa contra o chatbot

 ✅  5. Projetar arquitetura modular e extensível
         (preparada para Minimax, outros jogos, etc.)

 ✅  6. Documentar o projeto de forma completa
         (manual de uso, apresentação, código comentado)
```

---

<!-- ====================================================================== -->

## Slide 4 — Arquitetura Modular

### Diagrama da Arquitetura

```
  ┌─────────────────────────────────────────────────────────────┐
  │                        main.pl                              │
  │                  (Ponto de Entrada)                         │
  │            Carrega módulos e inicia o sistema               │
  └──────────────────────┬──────────────────────────────────────┘
                         │
                         ▼
  ┌─────────────────────────────────────────────────────────────┐
  │                       chatbot.pl                            │
  │                  (Controle de Fluxo)                        │
  │    • Loop principal          • Modo Aconselhamento          │
  │    • Processamento de menu   • Modo Jogo                    │
  │    • Tratamento de entradas  • Controle de turnos           │
  └───────┬─────────────────┬────────────────────┬──────────────┘
          │                 │                    │
          ▼                 ▼                    ▼
  ┌──────────────┐  ┌──────────────┐   ┌─────────────────┐
  │ interface.pl │  │    ia.pl     │   │  tabuleiro.pl   │
  │  (Interface) │  │    (IA)      │   │  (Lógica Base)  │
  ├──────────────┤  ├──────────────┤   ├─────────────────┤
  │ • Tabuleiro  │  │ • Heurísticas│   │ • Representação │
  │   ASCII      │  │ • Prioridades│   │   do tabuleiro  │
  │ • Menus      │  │ • Explicações│   │ • Vitória       │
  │ • Mensagens  │  │ • Avaliação  │   │ • Empate        │
  │ • Formatação │  │   de posição │   │ • Jogadas       │
  │ • Entrada    │  │ • Ameaças    │   │ • Combinações   │
  └──────┬───────┘  └──────┬───────┘   └────────┬────────┘
         │                 │                     │
         └─────────────────┴──────┬──────────────┘
                                  │
                           ┌──────▼──────┐
                           │  DEPENDÊNCIA │
                           │  COMPARTILHADA│
                           │  tabuleiro.pl │
                           └─────────────┘
```

### Fluxo de dependências

```
  tabuleiro.pl ←── ia.pl ←── chatbot.pl ──→ interface.pl
       ▲                                         │
       └─────────────────────────────────────────┘
```

> Todos os módulos dependem de `tabuleiro.pl` (base). O módulo `chatbot.pl` orquestra a interação entre IA e Interface.

---

<!-- ====================================================================== -->

## Slide 5 — Módulo de Lógica do Jogo (`tabuleiro.pl`)

### Representação do Tabuleiro

```
  Tabuleiro = [P1, P2, P3, P4, P5, P6, P7, P8, P9]

  Onde cada Pi ∈ {x, o, v}       (v = vazio)

     P1 | P2 | P3       Exemplo: [x, v, o, v, x, v, o, v, v]
    -----------
     P4 | P5 | P6            X  |  2  |  O
    -----------              -----------
     P7 | P8 | P9            4  |  X  |  6
                             -----------
                              O  |  8  |  9
```

### Predicados Principais

| Predicado | Função |
|---|---|
| `tabuleiro_inicial/1` | Gera tabuleiro vazio `[v,v,v,v,v,v,v,v,v]` |
| `posicao_valida/1` | Verifica se posição está entre 1 e 9 |
| `posicao_livre/2` | Verifica se posição contém `v` |
| `jogada_valida/2` | Combinação: posição válida **e** livre |
| `executar_jogada/4` | Coloca marca do jogador na posição |
| `vitoria/2` | Verifica se jogador completou uma combinação |
| `empate/1` | Tabuleiro cheio sem vencedor |
| `jogo_terminado/2` | Retorna `vitoria(x)`, `vitoria(o)` ou `empate` |
| `proximo_jogador/2` | Determina de quem é a vez pela contagem de peças |

### Combinações Vencedoras (8 no total)

```
  Linhas:        Colunas:        Diagonais:
  [1, 2, 3]      [1, 4, 7]       [1, 5, 9]
  [4, 5, 6]      [2, 5, 8]       [3, 5, 7]
  [7, 8, 9]      [3, 6, 9]
```

---

<!-- ====================================================================== -->

## Slide 6 — Módulo de IA e Heurísticas (`ia.pl`)

### Sistema de Prioridades

A IA usa um sistema de **prioridades em cascata**. A primeira regra satisfeita determina a jogada:

```
  ┌────────────────────────────────────────────────────────────────┐
  │  PRIORIDADE 1 │ VITÓRIA IMEDIATA                              │
  │  ★★★★★       │ Se posso vencer agora, venço!                  │
  ├────────────────────────────────────────────────────────────────┤
  │  PRIORIDADE 2 │ BLOQUEIO                                      │
  │  ★★★★☆       │ Se o oponente vence no próximo turno, bloqueio │
  ├────────────────────────────────────────────────────────────────┤
  │  PRIORIDADE 3 │ CENTRO (posição 5)                            │
  │  ★★★☆☆       │ Maior controle estratégico                     │
  ├────────────────────────────────────────────────────────────────┤
  │  PRIORIDADE 4 │ CANTOS (posições 1, 3, 7, 9)                  │
  │  ★★☆☆☆       │ Controle de diagonais. Prefere canto oposto   │
  ├────────────────────────────────────────────────────────────────┤
  │  PRIORIDADE 5 │ BORDAS (posições 2, 4, 6, 8)                  │
  │  ★☆☆☆☆       │ Última opção disponível                        │
  └────────────────────────────────────────────────────────────────┘
```

### Predicados de IA

| Predicado | Função |
|---|---|
| `melhor_jogada/3` | Aplica as 5 prioridades em cascata |
| `jogada_vencedora/3` | Testa cada posição livre buscando vitória |
| `jogar_centro/2` | Retorna posição 5 se livre |
| `jogar_canto/2` | Prefere canto oposto ao oponente |
| `jogar_borda/2` | Retorna qualquer borda livre |
| `explicar_jogada/4` | Retorna sugestão + explicação textual |
| `avaliar_posicao/3` | Pontuação numérica do estado (para expansão futura) |
| `contar_ameacas/3` | Conta combinações ainda viáveis para um jogador |

### Explicações Inteligentes

A função `explicar_jogada/4` retorna explicações estratégicas legíveis — recurso essencial do **Modo Aconselhamento**:

```prolog
  explicar_jogada(Tabuleiro, Jogador, Posicao, Explicacao) :-
      jogada_vencedora(Tabuleiro, Jogador, Posicao), !,
      Explicacao = 'Jogar aqui garante a vitoria!'.
```

---

<!-- ====================================================================== -->

## Slide 7 — Interface ASCII (`interface.pl`)

### Design da Interface

A interface foi projetada para ser **funcional e clara** usando apenas caracteres de texto:

```
  ┌─────────────────────────────────────────────┐
  │           COMPONENTES DA INTERFACE           │
  ├─────────────────────────────────────────────┤
  │                                             │
  │  ╔═══════════════════════════════════════╗  │
  │  ║   CHATBOT - JOGO DA VELHA            ║  │
  │  ║   Seu assistente inteligente!         ║  │
  │  ╚═══════════════════════════════════════╝  │
  │         ▲ Banner de boas-vindas             │
  │                                             │
  │  ┌─────────────────────────────────────┐    │
  │  │  1 - Modo Aconselhamento            │    │
  │  │  2 - Modo Jogo                      │    │
  │  │  3 - Ajuda                          │    │
  │  │  4 - Sair                           │    │
  │  └─────────────────────────────────────┘    │
  │         ▲ Menu de navegação                 │
  │                                             │
  │     -----------------                       │
  │     |  X  |  2  |  O  |                     │
  │     -----------------                       │
  │     |  4  |  X  |  6  |                     │
  │     -----------------                       │
  │     |  O  |  8  |  9  |                     │
  │     -----------------                       │
  │         ▲ Tabuleiro visual                  │
  │                                             │
  │  *** PARABENS! VOCE VENCEU! ***             │
  │         ▲ Mensagens de feedback             │
  │                                             │
  │  [ERRO] Posicao invalida!                   │
  │         ▲ Tratamento de erros               │
  └─────────────────────────────────────────────┘
```

### Recursos da Interface

| Recurso | Descrição |
|---|---|
| **Tabuleiro visual** | Posições vazias mostram o número correspondente |
| **Limpeza de tela** | Códigos ANSI para terminal limpo (com fallback) |
| **Entrada flexível** | Aceita `x`, `o`, `0` (zero), `v`, Enter vazio |
| **Mensagens de erro** | Feedback claro para entradas inválidas |
| **Linhas separadoras** | Organização visual com `===` e `---` |
| **Confirmações** | Perguntas sim/não com `s`/`n` |

---

<!-- ====================================================================== -->

## Slide 8 — Demonstração

### Exemplo 1: Modo Aconselhamento

```
  ============================================
         MODO ACONSELHAMENTO
  ============================================
  Informe o estado de cada posicao:

  Posicao 1: x      Posicao 4: v      Posicao 7: o
  Posicao 2: v      Posicao 5: x      Posicao 8: v
  Posicao 3: o      Posicao 6: v      Posicao 9: v

       Tabuleiro Atual               Sugestão:
     -----------------
     |  X  |  2  |  O  |    >> Jogue na posicao 9
     -----------------       >> Motivo: Jogar aqui garante
     |  4  |  X  |  6  |       a vitoria! Voce completa
     -----------------         uma diagonal.
     |  O  |  8  |  9  |
     -----------------       Como ficaria:
                              -----------------
                              |  X  |  2  |  O  |
                              -----------------
                              |  4  |  X  |  6  |
                              -----------------
                              |  O  |  8  |  X  |  ← vitória!
                              -----------------
```

### Exemplo 2: Modo Jogo (trecho)

```
  --- Sua vez (X) ---             --- Minha vez (O) ---
  Sua jogada (1-9): 5            Pensando...
                                  Eu jogo na posicao 1!
     -----------------
     |  1  |  2  |  3  |           -----------------
     -----------------              |  O  |  2  |  3  |
     |  4  |  X  |  6  |           -----------------
     -----------------              |  4  |  X  |  6  |
     |  7  |  8  |  9  |           -----------------
     -----------------              |  7  |  8  |  9  |
                                    -----------------
```

---

<!-- ====================================================================== -->

## Slide 9 — Possibilidades de Evolução

### Roadmap de Expansão

```
  ATUAL (v1.0)                    CURTO PRAZO                 LONGO PRAZO
  ─────────────                   ───────────                 ───────────
  ┌──────────────┐   ┌───────────────────────┐   ┌────────────────────────┐
  │ Heurísticas  │──▶│ Algoritmo Minimax     │──▶│ Minimax com poda      │
  │ por          │   │ (busca completa na    │   │ Alpha-Beta (eficiente) │
  │ prioridade   │   │  árvore de jogo)      │   │                        │
  └──────────────┘   └───────────────────────┘   └────────────────────────┘

  ┌──────────────┐   ┌───────────────────────┐   ┌────────────────────────┐
  │ Dificuldade  │──▶│ Fácil / Médio /       │──▶│ IA adaptativa que      │
  │ única        │   │ Difícil               │   │ aprende com o jogador  │
  └──────────────┘   └───────────────────────┘   └────────────────────────┘

  ┌──────────────┐   ┌───────────────────────┐   ┌────────────────────────┐
  │ Jogo da Velha│──▶│ Sudoku, Damas         │──▶│ Xadrez (com Minimax   │
  │ apenas       │   │ (tabuleiros maiores)  │   │  + avaliação complexa) │
  └──────────────┘   └───────────────────────┘   └────────────────────────┘

  ┌──────────────┐   ┌───────────────────────┐   ┌────────────────────────┐
  │ Interface    │──▶│ Histórico de partidas │──▶│ Interface gráfica      │
  │ ASCII básica │   │ Estatísticas          │   │ (web ou desktop)       │
  └──────────────┘   └───────────────────────┘   └────────────────────────┘
```

### Detalhe: Minimax para Jogo da Velha

```
  Árvore de decisão (simplificada):

                        Estado Atual
                       /      |      \
                    Pos 1   Pos 5   Pos 9    ← jogadas possíveis
                   /    \     |     /    \
                 ...    ...  ...  ...    ...  ← respostas do oponente
                                              
  Minimax avalia TODOS os caminhos até o fim da partida
  e escolhe o que maximiza as chances de vitória.

  Complexidade: ~9! = 362.880 estados (tratável para 3x3)
  Com poda Alpha-Beta: reduz para ~√(9!) estados
```

### Por que expandir?

- **Sudoku:** Prolog é excelente para problemas de satisfação de restrições (CSP)
- **Damas/Xadrez:** Demonstram escalabilidade do Minimax + poda Alpha-Beta
- **Aprendizado:** A arquitetura modular permite trocar `tabuleiro.pl` e `ia.pl` para novos jogos

---

<!-- ====================================================================== -->

## Slide 10 — Conclusão

### O que foi alcançado

```
  ✅  Chatbot funcional com dois modos de operação
  ✅  IA baseada em heurísticas com 5 níveis de prioridade
  ✅  Interface ASCII clara e amigável
  ✅  Arquitetura modular em 5 módulos independentes
  ✅  Código totalmente comentado e documentado
  ✅  Tratamento robusto de erros e entradas inválidas
  ✅  Explicações estratégicas para modo aconselhamento
```

### Lições aprendidas

| Aspecto | Aprendizado |
|---|---|
| **Prolog** | Paradigma declarativo simplifica a lógica de jogos |
| **Modularidade** | Separação de responsabilidades facilita manutenção e expansão |
| **Heurísticas** | Sistema de prioridades é simples, eficaz e interpretável |
| **Interface** | Arte ASCII é limitada, mas funcional para protótipos |
| **Documentação** | Código comentado e docs são tão importantes quanto o código |

### Palavras Finais

> O projeto demonstra como a **programação lógica** pode ser aplicada de forma
> prática e didática na construção de sistemas inteligentes. A arquitetura
> modular permite que este chatbot evolua — de um simples jogo da velha
> para um sistema de IA capaz de lidar com jogos de maior complexidade.

```
  ╔═══════════════════════════════════════════════════════╗
  ║                                                       ║
  ║              Obrigado pela atenção!                   ║
  ║                                                       ║
  ║   Projeto: Chatbot Jogo da Velha em Prolog            ║
  ║   Linguagem: SWI-Prolog                               ║
  ║   Engenharia da Computação                            ║
  ║                                                       ║
  ╚═══════════════════════════════════════════════════════╝
```

---

*Apresentação gerada como parte da documentação do projeto acadêmico.*
