% ============================================================================
% tabuleiro.pl - Módulo de Lógica do Jogo da Velha
% ============================================================================
% Este módulo contém toda a lógica fundamental do jogo da velha:
%   - Representação do tabuleiro
%   - Verificação de vitória e empate
%   - Validação e execução de jogadas
%
% Representação do Tabuleiro:
%   O tabuleiro é uma lista de 9 elementos (posições 1 a 9).
%   Cada posição pode ser: x, o, ou v (vazio).
%
%   Layout das posições:
%     1 | 2 | 3
%    -----------
%     4 | 5 | 6
%    -----------
%     7 | 8 | 9
%
% Projeto acadêmico - Engenharia da Computação
% ============================================================================

% ----------------------------------------------------------------------------
% tabuleiro_inicial(-Tabuleiro)
%   Gera um tabuleiro vazio (todas as posições com 'v').
% ----------------------------------------------------------------------------
tabuleiro_inicial([v, v, v, v, v, v, v, v, v]).

% ----------------------------------------------------------------------------
% posicao_valida(+Posicao)
%   Verifica se a posição informada está entre 1 e 9.
%   Se Posicao não estiver instanciada, gera valores de 1 a 9.
% ----------------------------------------------------------------------------
posicao_valida(P) :- nonvar(P), !, integer(P), P >= 1, P =< 9.
posicao_valida(P) :- between(1, 9, P).

% ----------------------------------------------------------------------------
% posicao_livre(+Tabuleiro, ?Posicao)
%   Verifica se a posição está livre (contém 'v') no tabuleiro.
%   Se Posicao não estiver instanciada, gera posições livres por backtracking.
% ----------------------------------------------------------------------------
posicao_livre(Tabuleiro, Pos) :-
    posicao_valida(Pos),
    nth1(Pos, Tabuleiro, v).

% ----------------------------------------------------------------------------
% jogada_valida(+Tabuleiro, +Posicao)
%   Verifica se uma jogada é válida: posição dentro do range e livre.
% ----------------------------------------------------------------------------
jogada_valida(Tabuleiro, Pos) :-
    posicao_valida(Pos),
    posicao_livre(Tabuleiro, Pos).

% ----------------------------------------------------------------------------
% executar_jogada(+Tabuleiro, +Posicao, +Jogador, -NovoTabuleiro)
%   Executa uma jogada: coloca a marca do jogador (x ou o) na posição.
%   Falha se a jogada não for válida.
% ----------------------------------------------------------------------------
executar_jogada(Tabuleiro, Pos, Jogador, NovoTabuleiro) :-
    jogada_valida(Tabuleiro, Pos),
    substituir(Tabuleiro, Pos, Jogador, NovoTabuleiro).

% ----------------------------------------------------------------------------
% substituir(+Lista, +Posicao, +Elemento, -NovaLista)
%   Substitui o elemento na posição indicada (1-based) da lista.
% ----------------------------------------------------------------------------
substituir([_|T], 1, Elem, [Elem|T]).
substituir([H|T], Pos, Elem, [H|T2]) :-
    Pos > 1,
    Pos1 is Pos - 1,
    substituir(T, Pos1, Elem, T2).

% ----------------------------------------------------------------------------
% Combinações vencedoras
%   Cada combinacao_vitoria/1 representa um trio de posições que,
%   se preenchidas pelo mesmo jogador, configuram vitória.
% ----------------------------------------------------------------------------
% Linhas
combinacao_vitoria([1, 2, 3]).
combinacao_vitoria([4, 5, 6]).
combinacao_vitoria([7, 8, 9]).
% Colunas
combinacao_vitoria([1, 4, 7]).
combinacao_vitoria([2, 5, 8]).
combinacao_vitoria([3, 6, 9]).
% Diagonais
combinacao_vitoria([1, 5, 9]).
combinacao_vitoria([3, 5, 7]).

% ----------------------------------------------------------------------------
% vitoria(+Tabuleiro, +Jogador)
%   Verifica se o jogador (x ou o) venceu a partida.
%   Verdadeiro se alguma combinação vencedora está toda preenchida
%   pelo mesmo jogador.
% ----------------------------------------------------------------------------
vitoria(Tabuleiro, Jogador) :-
    combinacao_vitoria([A, B, C]),
    nth1(A, Tabuleiro, Jogador),
    nth1(B, Tabuleiro, Jogador),
    nth1(C, Tabuleiro, Jogador).

% ----------------------------------------------------------------------------
% empate(+Tabuleiro)
%   Verifica se houve empate: ninguém venceu e não há posições livres.
% ----------------------------------------------------------------------------
empate(Tabuleiro) :-
    \+ vitoria(Tabuleiro, x),
    \+ vitoria(Tabuleiro, o),
    \+ member(v, Tabuleiro).

% ----------------------------------------------------------------------------
% jogo_terminado(+Tabuleiro, -Resultado)
%   Verifica se o jogo terminou e retorna o resultado:
%     vitoria(x)  - X venceu
%     vitoria(o)  - O venceu
%     empate      - Empate
%   Falha se o jogo ainda não terminou.
% ----------------------------------------------------------------------------
jogo_terminado(Tabuleiro, vitoria(x)) :- vitoria(Tabuleiro, x), !.
jogo_terminado(Tabuleiro, vitoria(o)) :- vitoria(Tabuleiro, o), !.
jogo_terminado(Tabuleiro, empate)     :- empate(Tabuleiro).

% ----------------------------------------------------------------------------
% posicoes_livres(+Tabuleiro, -ListaPosicoes)
%   Retorna a lista de todas as posições livres no tabuleiro.
% ----------------------------------------------------------------------------
posicoes_livres(Tabuleiro, Livres) :-
    findall(Pos, (between(1, 9, Pos), posicao_livre(Tabuleiro, Pos)), Livres).

% ----------------------------------------------------------------------------
% oponente(+Jogador, -Oponente)
%   Retorna o oponente do jogador informado.
% ----------------------------------------------------------------------------
oponente(x, o).
oponente(o, x).

% ----------------------------------------------------------------------------
% contar_pecas(+Tabuleiro, +Jogador, -Quantidade)
%   Conta quantas peças de um jogador estão no tabuleiro.
% ----------------------------------------------------------------------------
contar_pecas(Tabuleiro, Jogador, Qtd) :-
    include(=(Jogador), Tabuleiro, Pecas),
    length(Pecas, Qtd).

% ----------------------------------------------------------------------------
% proximo_jogador(+Tabuleiro, -Jogador)
%   Determina de quem é a vez com base na quantidade de peças.
%   X sempre começa, então se X e O têm a mesma quantidade, é vez de X.
% ----------------------------------------------------------------------------
proximo_jogador(Tabuleiro, x) :-
    contar_pecas(Tabuleiro, x, Qx),
    contar_pecas(Tabuleiro, o, Qo),
    Qx =< Qo, !.
proximo_jogador(_, o).
