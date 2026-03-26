% ============================================================================
% interface.pl - Módulo de Interface ASCII
% ============================================================================
% Este módulo é responsável por toda a apresentação visual do programa:
%   - Exibição do tabuleiro em arte ASCII
%   - Menus de navegação
%   - Mensagens de feedback
%   - Formatação de texto
%
% Projeto acadêmico - Engenharia da Computação
% ============================================================================

% Carrega módulos necessários
:- ensure_loaded(tabuleiro).

% ----------------------------------------------------------------------------
% limpar_tela
%   Tenta limpar a tela do terminal.
%   Usa códigos ANSI (funciona na maioria dos terminais modernos).
% ----------------------------------------------------------------------------
limpar_tela :-
    write('\33\[2J'),    % Código ANSI para limpar tela
    write('\33\[H'), !.  % Código ANSI para mover cursor ao início
limpar_tela.             % Fallback silencioso se não funcionar

% ----------------------------------------------------------------------------
% linha_separadora
%   Imprime uma linha separadora visual.
% ----------------------------------------------------------------------------
linha_separadora :-
    writeln('============================================').

linha_fina :-
    writeln('--------------------------------------------').

% ----------------------------------------------------------------------------
% banner_principal
%   Exibe o banner de boas-vindas do chatbot.
% ----------------------------------------------------------------------------
banner_principal :-
    nl,
    linha_separadora,
    writeln('     CHATBOT - JOGO DA VELHA'),
    writeln('     Seu assistente inteligente!'),
    linha_separadora,
    writeln('  Projeto de Engenharia da Computacao'),
    linha_separadora,
    nl.

% ----------------------------------------------------------------------------
% exibir_tabuleiro(+Tabuleiro)
%   Exibe o tabuleiro de forma visual em arte ASCII.
%   Posições vazias (v) são mostradas com o número da posição.
% ----------------------------------------------------------------------------
exibir_tabuleiro(Tabuleiro) :-
    nl,
    nth1(1, Tabuleiro, P1), nth1(2, Tabuleiro, P2), nth1(3, Tabuleiro, P3),
    nth1(4, Tabuleiro, P4), nth1(5, Tabuleiro, P5), nth1(6, Tabuleiro, P6),
    nth1(7, Tabuleiro, P7), nth1(8, Tabuleiro, P8), nth1(9, Tabuleiro, P9),
    formatar_posicao(P1, 1, D1), formatar_posicao(P2, 2, D2), formatar_posicao(P3, 3, D3),
    formatar_posicao(P4, 4, D4), formatar_posicao(P5, 5, D5), formatar_posicao(P6, 6, D6),
    formatar_posicao(P7, 7, D7), formatar_posicao(P8, 8, D8), formatar_posicao(P9, 9, D9),
    writeln('       Tabuleiro Atual'),
    writeln('     -----------------'),
    format('     |  ~w  |  ~w  |  ~w  |~n', [D1, D2, D3]),
    writeln('     -----------------'),
    format('     |  ~w  |  ~w  |  ~w  |~n', [D4, D5, D6]),
    writeln('     -----------------'),
    format('     |  ~w  |  ~w  |  ~w  |~n', [D7, D8, D9]),
    writeln('     -----------------'),
    nl.

% ----------------------------------------------------------------------------
% formatar_posicao(+Valor, +NumPosicao, -Display)
%   Converte o valor interno para exibição:
%     v -> número da posição (para o usuário saber onde jogar)
%     x -> 'X'
%     o -> 'O'
% ----------------------------------------------------------------------------
formatar_posicao(v, Num, Num) :- !.
formatar_posicao(x, _, 'X') :- !.
formatar_posicao(o, _, 'O').

% ----------------------------------------------------------------------------
% exibir_menu_principal
%   Mostra o menu principal do chatbot.
% ----------------------------------------------------------------------------
exibir_menu_principal :-
    nl,
    linha_separadora,
    writeln('           MENU PRINCIPAL'),
    linha_separadora,
    writeln('  1 - Modo Aconselhamento'),
    writeln('      (Eu sugiro a melhor jogada!)'),
    nl,
    writeln('  2 - Modo Jogo'),
    writeln('      (Jogue contra mim!)'),
    nl,
    writeln('  3 - Ajuda / Instrucoes'),
    nl,
    writeln('  4 - Sair'),
    linha_separadora,
    nl.

% ----------------------------------------------------------------------------
% exibir_ajuda
%   Mostra as instruções de uso do chatbot.
% ----------------------------------------------------------------------------
exibir_ajuda :-
    nl,
    linha_separadora,
    writeln('           AJUDA / INSTRUCOES'),
    linha_separadora,
    nl,
    writeln('  O Jogo da Velha e jogado em um tabuleiro 3x3.'),
    writeln('  Dois jogadores se alternam: X e O.'),
    writeln('  O objetivo e alinhar 3 simbolos em'),
    writeln('  linha, coluna ou diagonal.'),
    nl,
    linha_fina,
    writeln('  POSICOES DO TABULEIRO:'),
    linha_fina,
    writeln('     1 | 2 | 3'),
    writeln('    -----------'),
    writeln('     4 | 5 | 6'),
    writeln('    -----------'),
    writeln('     7 | 8 | 9'),
    nl,
    linha_fina,
    writeln('  MODO ACONSELHAMENTO:'),
    linha_fina,
    writeln('  - Informe o estado atual do tabuleiro'),
    writeln('  - O chatbot sugere a melhor jogada'),
    writeln('  - Ideal para aprender estrategias!'),
    nl,
    linha_fina,
    writeln('  MODO JOGO:'),
    linha_fina,
    writeln('  - Voce joga como X contra o chatbot (O)'),
    writeln('  - X sempre comeca'),
    writeln('  - Digite o numero da posicao desejada'),
    nl,
    linha_fina,
    writeln('  DICAS DE ESTRATEGIA:'),
    linha_fina,
    writeln('  - O centro (posicao 5) e a melhor abertura'),
    writeln('  - Cantos (1,3,7,9) sao otimas posicoes'),
    writeln('  - Tente criar "bifurcacoes" (duas ameacas)'),
    nl,
    linha_separadora,
    writeln('  Pressione ENTER para voltar ao menu...'),
    read_line_to_string(user_input, _).

% ----------------------------------------------------------------------------
% mensagem_vitoria(+Jogador)
%   Exibe mensagem de vitória personalizada.
% ----------------------------------------------------------------------------
mensagem_vitoria(x) :-
    nl,
    writeln('  ***********************************'),
    writeln('  *   PARABENS! VOCE VENCEU! (X)   *'),
    writeln('  ***********************************'),
    nl.

mensagem_vitoria(o) :-
    nl,
    writeln('  ***********************************'),
    writeln('  *   EU VENCI! (O) Boa partida!    *'),
    writeln('  ***********************************'),
    nl.

% ----------------------------------------------------------------------------
% mensagem_empate
%   Exibe mensagem de empate.
% ----------------------------------------------------------------------------
mensagem_empate :-
    nl,
    writeln('  ***********************************'),
    writeln('  *   EMPATE! Que jogo acirrado!    *'),
    writeln('  ***********************************'),
    nl.

% ----------------------------------------------------------------------------
% mensagem_erro(+Tipo)
%   Exibe mensagens de erro conforme o tipo.
% ----------------------------------------------------------------------------
mensagem_erro(posicao_invalida) :-
    writeln('  [ERRO] Posicao invalida! Digite um numero de 1 a 9.').
mensagem_erro(posicao_ocupada) :-
    writeln('  [ERRO] Essa posicao ja esta ocupada! Escolha outra.').
mensagem_erro(entrada_invalida) :-
    writeln('  [ERRO] Entrada invalida! Tente novamente.').
mensagem_erro(tabuleiro_invalido) :-
    writeln('  [ERRO] Estado do tabuleiro invalido!').

% ----------------------------------------------------------------------------
% solicitar_posicao(-Posicao)
%   Solicita ao usuário que digite uma posição.
%   Retorna a posição como inteiro, ou 'erro' se a entrada for inválida.
% ----------------------------------------------------------------------------
solicitar_posicao(Posicao) :-
    write('  Sua jogada (1-9): '),
    read_line_to_string(user_input, Entrada),
    (   number_string(Posicao, Entrada)
    ->  true
    ;   Posicao = erro
    ).

% ----------------------------------------------------------------------------
% solicitar_opcao_menu(-Opcao)
%   Solicita ao usuário que escolha uma opção do menu.
% ----------------------------------------------------------------------------
solicitar_opcao_menu(Opcao) :-
    write('  Escolha uma opcao: '),
    read_line_to_string(user_input, Entrada),
    (   number_string(Opcao, Entrada)
    ->  true
    ;   Opcao = erro
    ).

% ----------------------------------------------------------------------------
% solicitar_sim_nao(-Resposta)
%   Solicita uma resposta sim/não ao usuário.
%   Retorna 'sim' ou 'nao'.
% ----------------------------------------------------------------------------
solicitar_sim_nao(Resposta) :-
    write('  (s/n): '),
    read_line_to_string(user_input, Entrada),
    string_lower(Entrada, EntradaLower),
    (   (EntradaLower = "s" ; EntradaLower = "sim")
    ->  Resposta = sim
    ;   Resposta = nao
    ).

% ----------------------------------------------------------------------------
% pausar
%   Aguarda o usuário pressionar ENTER.
% ----------------------------------------------------------------------------
pausar :-
    nl,
    write('  Pressione ENTER para continuar...'),
    read_line_to_string(user_input, _).
