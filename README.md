# Chatbot - Jogo da Velha em Prolog

## Descrição

Chatbot inteligente desenvolvido em **SWI-Prolog** que auxilia no jogo da velha (tic-tac-toe). O programa oferece dois modos de operação: **aconselhamento de jogadas** e **jogo contra o computador**.

Projeto acadêmico para o curso de **Engenharia da Computação**.

## Estrutura do Projeto

```
chatbot_jogo_velha/
├── main.pl          # Arquivo principal / ponto de entrada
├── tabuleiro.pl     # Módulo de lógica do jogo
├── ia.pl            # Módulo de IA / heurísticas
├── interface.pl     # Módulo de interface ASCII
├── chatbot.pl       # Módulo de controle do chatbot
└── README.md        # Esta documentação
```

### Módulos

| Módulo | Responsabilidade |
|---|---|
| `tabuleiro.pl` | Representação do tabuleiro, verificação de vitória/empate, validação e execução de jogadas |
| `ia.pl` | Heurísticas para escolha de jogadas, avaliação de posições, explicações estratégicas |
| `interface.pl` | Exibição ASCII do tabuleiro, menus, mensagens de feedback |
| `chatbot.pl` | Loop principal, modos de operação, tratamento de entrada do usuário |
| `main.pl` | Carrega todos os módulos, ponto de entrada |

## Requisitos

- [SWI-Prolog](https://www.swi-prolog.org/) (versão 8.0 ou superior)

### Instalação do SWI-Prolog

**Ubuntu/Debian:**
```bash
sudo apt install swi-prolog
```

**macOS (Homebrew):**
```bash
brew install swi-prolog
```

**Windows:**
Baixe o instalador em https://www.swi-prolog.org/download/stable

## Como Executar

### Opção 1: Interativo
```bash
swipl main.pl
?- main.
```

### Opção 2: Execução direta
```bash
swipl -g main -t halt main.pl
```

## Modos de Operação

### 1. Modo Aconselhamento
Informe o estado atual do tabuleiro (posição por posição) e o chatbot sugere a melhor jogada, com explicação da estratégia utilizada.

### 2. Modo Jogo
Jogue como **X** contra o chatbot (**O**). O chatbot usa heurísticas para escolher suas jogadas.

## Heurísticas da IA

O sistema de decisão utiliza as seguintes prioridades:

1. **Vitória imediata** — Se pode vencer, vence.
2. **Bloqueio** — Se o oponente pode vencer, bloqueia.
3. **Centro** — Posição 5 (maior controle estratégico).
4. **Cantos** — Posições 1, 3, 7, 9 (controle de diagonais).
5. **Bordas** — Posições 2, 4, 6, 8 (última opção).

## Representação do Tabuleiro

```
  1 | 2 | 3
 -----------
  4 | 5 | 6
 -----------
  7 | 8 | 9
```

Internamente, o tabuleiro é uma lista de 9 elementos:
- `x` — Jogador X
- `o` — Jogador O
- `v` — Posição vazia

## Possíveis Expansões Futuras

- [ ] Algoritmo Minimax com poda Alpha-Beta
- [ ] Níveis de dificuldade (fácil, médio, difícil)
- [ ] Modo jogador vs jogador
- [ ] Suporte a outros jogos (Sudoku, Damas, etc.)
- [ ] Histórico de partidas
- [ ] Interface gráfica (opcional)

## Licença

Projeto acadêmico — uso livre para fins educacionais.
