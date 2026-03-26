% ============================================================================
% ia.pl - Módulo de Inteligência Artificial / Heurísticas
% ============================================================================
% Este módulo implementa a lógica de decisão do chatbot para escolher
% a melhor jogada. Utiliza um sistema de prioridades (heurísticas) que
% pode ser facilmente expandido para algoritmos mais avançados (Minimax,
% Alpha-Beta, etc.) ou para outros jogos.
%
% Sistema de Prioridades:
%   1. Ganhar imediatamente (se possível)
%   2. Bloquear vitória iminente do oponente
%   3. Jogar no centro (posição 5)
%   4. Jogar em um canto (posições 1, 3, 7, 9)
%   5. Jogar em uma borda (posições 2, 4, 6, 8)
%
% Projeto acadêmico - Engenharia da Computação
% ============================================================================

% Carrega o módulo de lógica do tabuleiro
:- ensure_loaded(tabuleiro).

% ----------------------------------------------------------------------------
% melhor_jogada(+Tabuleiro, +Jogador, -Posicao)
%   Determina a melhor jogada para o jogador no estado atual do tabuleiro.
%   Aplica as heurísticas em ordem de prioridade.
% ----------------------------------------------------------------------------
melhor_jogada(Tabuleiro, Jogador, Posicao) :-
    % Prioridade 1: Tentar vencer imediatamente
    jogada_vencedora(Tabuleiro, Jogador, Posicao), !.

melhor_jogada(Tabuleiro, Jogador, Posicao) :-
    % Prioridade 2: Bloquear vitória do oponente
    oponente(Jogador, Oponente),
    jogada_vencedora(Tabuleiro, Oponente, Posicao), !.

melhor_jogada(Tabuleiro, _, Posicao) :-
    % Prioridade 3: Jogar no centro
    jogar_centro(Tabuleiro, Posicao), !.

melhor_jogada(Tabuleiro, _, Posicao) :-
    % Prioridade 4: Jogar em um canto
    jogar_canto(Tabuleiro, Posicao), !.

melhor_jogada(Tabuleiro, _, Posicao) :-
    % Prioridade 5: Jogar em uma borda
    jogar_borda(Tabuleiro, Posicao), !.

melhor_jogada(Tabuleiro, _, Posicao) :-
    % Fallback: qualquer posição livre
    posicao_livre(Tabuleiro, Posicao), !.

% ----------------------------------------------------------------------------
% jogada_vencedora(+Tabuleiro, +Jogador, -Posicao)
%   Encontra uma jogada que dá vitória imediata ao jogador.
%   Testa cada posição livre e verifica se resulta em vitória.
% ----------------------------------------------------------------------------
jogada_vencedora(Tabuleiro, Jogador, Posicao) :-
    posicao_livre(Tabuleiro, Posicao),
    executar_jogada(Tabuleiro, Posicao, Jogador, NovoTabuleiro),
    vitoria(NovoTabuleiro, Jogador).

% ----------------------------------------------------------------------------
% jogar_centro(+Tabuleiro, -Posicao)
%   Retorna a posição central (5) se estiver livre.
% ----------------------------------------------------------------------------
jogar_centro(Tabuleiro, 5) :-
    posicao_livre(Tabuleiro, 5).

% ----------------------------------------------------------------------------
% Definição de cantos e bordas
% ----------------------------------------------------------------------------
canto(1). canto(3). canto(7). canto(9).
borda(2). borda(4). borda(6). borda(8).

% ----------------------------------------------------------------------------
% jogar_canto(+Tabuleiro, -Posicao)
%   Retorna um canto livre. Prefere cantos opostos a cantos já
%   ocupados pelo oponente (estratégia de controle de diagonais).
% ----------------------------------------------------------------------------
jogar_canto(Tabuleiro, Posicao) :-
    canto_oposto_ocupado(Tabuleiro, Posicao), !.
jogar_canto(Tabuleiro, Posicao) :-
    canto(Posicao),
    posicao_livre(Tabuleiro, Posicao).

% ----------------------------------------------------------------------------
% canto_oposto(+Canto1, -Canto2)
%   Define os pares de cantos opostos.
% ----------------------------------------------------------------------------
canto_oposto(1, 9). canto_oposto(9, 1).
canto_oposto(3, 7). canto_oposto(7, 3).

% ----------------------------------------------------------------------------
% canto_oposto_ocupado(+Tabuleiro, -Posicao)
%   Se o oponente ocupa um canto, tenta jogar no canto oposto.
% ----------------------------------------------------------------------------
canto_oposto_ocupado(Tabuleiro, Posicao) :-
    canto_oposto(CantoOcupado, Posicao),
    nth1(CantoOcupado, Tabuleiro, Marca),
    Marca \= v,
    posicao_livre(Tabuleiro, Posicao).

% ----------------------------------------------------------------------------
% jogar_borda(+Tabuleiro, -Posicao)
%   Retorna uma borda livre.
% ----------------------------------------------------------------------------
jogar_borda(Tabuleiro, Posicao) :-
    borda(Posicao),
    posicao_livre(Tabuleiro, Posicao).

% ----------------------------------------------------------------------------
% explicar_jogada(+Tabuleiro, +Jogador, -Posicao, -Explicacao)
%   Além de escolher a melhor jogada, retorna uma explicação textual
%   do motivo da escolha (útil para o modo aconselhamento).
% ----------------------------------------------------------------------------
explicar_jogada(Tabuleiro, Jogador, Posicao, Explicacao) :-
    jogada_vencedora(Tabuleiro, Jogador, Posicao), !,
    Explicacao = 'Jogar aqui garante a vitoria! Voce completa uma linha/coluna/diagonal.'.

explicar_jogada(Tabuleiro, Jogador, Posicao, Explicacao) :-
    oponente(Jogador, Oponente),
    jogada_vencedora(Tabuleiro, Oponente, Posicao), !,
    Explicacao = 'Jogada de bloqueio! O oponente venceria se voce nao jogasse aqui.'.

explicar_jogada(Tabuleiro, _, Posicao, Explicacao) :-
    jogar_centro(Tabuleiro, Posicao), !,
    Explicacao = 'O centro e a melhor posicao estrategica. Controla mais combinacoes.'.

explicar_jogada(Tabuleiro, _, Posicao, Explicacao) :-
    jogar_canto(Tabuleiro, Posicao), !,
    Explicacao = 'Cantos sao boas posicoes estrategicas. Controlam diagonais e bordas.'.

explicar_jogada(Tabuleiro, _, Posicao, Explicacao) :-
    jogar_borda(Tabuleiro, Posicao), !,
    Explicacao = 'Jogada na borda. Menos estrategica, mas e a melhor opcao disponivel.'.

explicar_jogada(Tabuleiro, _, Posicao, Explicacao) :-
    posicao_livre(Tabuleiro, Posicao), !,
    Explicacao = 'Unica posicao disponivel.'.

% ----------------------------------------------------------------------------
% avaliar_posicao(+Tabuleiro, +Jogador, -Pontuacao)
%   Avalia a posição atual do tabuleiro para um jogador.
%   Pontuação positiva favorece o jogador, negativa favorece o oponente.
%   (Preparado para expansão futura com Minimax)
% ----------------------------------------------------------------------------
avaliar_posicao(Tabuleiro, Jogador, 100) :-
    vitoria(Tabuleiro, Jogador), !.
avaliar_posicao(Tabuleiro, Jogador, -100) :-
    oponente(Jogador, Oponente),
    vitoria(Tabuleiro, Oponente), !.
avaliar_posicao(Tabuleiro, Jogador, Pontuacao) :-
    contar_ameacas(Tabuleiro, Jogador, AmeacasJ),
    oponente(Jogador, Oponente),
    contar_ameacas(Tabuleiro, Oponente, AmeacasO),
    Pontuacao is AmeacasJ - AmeacasO.

% ----------------------------------------------------------------------------
% contar_ameacas(+Tabuleiro, +Jogador, -NumAmeacas)
%   Conta quantas linhas/colunas/diagonais o jogador ainda pode completar
%   (combinações onde ele tem pelo menos uma peça e nenhuma do oponente).
% ----------------------------------------------------------------------------
contar_ameacas(Tabuleiro, Jogador, NumAmeacas) :-
    findall(1, ameaca(Tabuleiro, Jogador), Ameacas),
    length(Ameacas, NumAmeacas).

ameaca(Tabuleiro, Jogador) :-
    oponente(Jogador, Oponente),
    combinacao_vitoria([A, B, C]),
    nth1(A, Tabuleiro, Va),
    nth1(B, Tabuleiro, Vb),
    nth1(C, Tabuleiro, Vc),
    % Pelo menos uma peça do jogador na combinação
    (Va = Jogador ; Vb = Jogador ; Vc = Jogador),
    % Nenhuma peça do oponente na combinação
    Va \= Oponente, Vb \= Oponente, Vc \= Oponente.
