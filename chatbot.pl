% ============================================================================
% chatbot.pl - Módulo Principal do Chatbot
% ============================================================================
% Este módulo gerencia o fluxo principal do chatbot, incluindo:
%   - Loop principal de interação
%   - Modo Aconselhamento (sugere jogadas)
%   - Modo Jogo (usuário vs chatbot)
%   - Tratamento de entradas inválidas
%
% O chatbot utiliza os módulos de tabuleiro, IA e interface para
% oferecer uma experiência completa ao usuário.
%
% Projeto acadêmico - Engenharia da Computação
% ============================================================================

% Carrega módulos necessários
:- ensure_loaded(tabuleiro).
:- ensure_loaded(ia).
:- ensure_loaded(interface).

% ============================================================================
% LOOP PRINCIPAL
% ============================================================================

% ----------------------------------------------------------------------------
% iniciar_chatbot
%   Ponto de entrada principal do chatbot.
%   Exibe o banner e inicia o loop do menu.
% ----------------------------------------------------------------------------
iniciar_chatbot :-
    banner_principal,
    loop_menu_principal.

% ----------------------------------------------------------------------------
% loop_menu_principal
%   Loop principal que exibe o menu e processa a escolha do usuário.
%   Continua até que o usuário escolha sair (opção 4).
% ----------------------------------------------------------------------------
loop_menu_principal :-
    exibir_menu_principal,
    solicitar_opcao_menu(Opcao),
    processar_opcao_menu(Opcao).

% ----------------------------------------------------------------------------
% processar_opcao_menu(+Opcao)
%   Processa a opção escolhida no menu principal.
% ----------------------------------------------------------------------------
processar_opcao_menu(1) :-
    !, modo_aconselhamento,
    loop_menu_principal.

processar_opcao_menu(2) :-
    !, modo_jogo,
    loop_menu_principal.

processar_opcao_menu(3) :-
    !, exibir_ajuda,
    loop_menu_principal.

processar_opcao_menu(4) :-
    !,
    nl,
    linha_separadora,
    writeln('  Obrigado por jogar! Ate a proxima! :)'),
    linha_separadora,
    nl.

processar_opcao_menu(_) :-
    mensagem_erro(entrada_invalida),
    loop_menu_principal.

% ============================================================================
% MODO ACONSELHAMENTO
% ============================================================================
% Neste modo, o usuário informa o estado do tabuleiro e o chatbot
% sugere a melhor jogada com uma explicação.
% ============================================================================

% ----------------------------------------------------------------------------
% modo_aconselhamento
%   Inicia o modo de aconselhamento.
% ----------------------------------------------------------------------------
modo_aconselhamento :-
    nl,
    linha_separadora,
    writeln('       MODO ACONSELHAMENTO'),
    linha_separadora,
    writeln('  Vou te ajudar a encontrar a melhor jogada!'),
    writeln('  Informe o estado atual do tabuleiro.'),
    nl,
    loop_aconselhamento.

% ----------------------------------------------------------------------------
% loop_aconselhamento
%   Loop do modo aconselhamento: solicita tabuleiro, sugere jogada,
%   pergunta se deseja continuar.
% ----------------------------------------------------------------------------
loop_aconselhamento :-
    solicitar_tabuleiro(Tabuleiro),
    (   Tabuleiro = voltar
    ->  true  % Volta ao menu principal
    ;   analisar_e_aconselhar(Tabuleiro),
        nl,
        write('  Deseja analisar outro tabuleiro?'),
        solicitar_sim_nao(Resp),
        (   Resp = sim
        ->  loop_aconselhamento
        ;   true
        )
    ).

% ----------------------------------------------------------------------------
% solicitar_tabuleiro(-Tabuleiro)
%   Solicita ao usuário que informe o estado do tabuleiro.
%   O usuário informa posição por posição.
%   Retorna 'voltar' se o usuário quiser cancelar.
% ----------------------------------------------------------------------------
solicitar_tabuleiro(Tabuleiro) :-
    writeln('  Informe o estado de cada posicao:'),
    writeln('  Use: x, o, ou v (vazio)'),
    writeln('  Digite "voltar" para retornar ao menu.'),
    nl,
    writeln('     1 | 2 | 3'),
    writeln('    -----------'),
    writeln('     4 | 5 | 6'),
    writeln('    -----------'),
    writeln('     7 | 8 | 9'),
    nl,
    solicitar_posicoes(1, [], Tabuleiro).

% ----------------------------------------------------------------------------
% solicitar_posicoes(+NumPosicao, +Acumulador, -Tabuleiro)
%   Solicita cada posição do tabuleiro recursivamente.
% ----------------------------------------------------------------------------
solicitar_posicoes(10, TabAcc, Tabuleiro) :-
    !, reverse(TabAcc, Tabuleiro).

solicitar_posicoes(Num, TabAcc, Tabuleiro) :-
    format('  Posicao ~w: ', [Num]),
    read_line_to_string(user_input, Entrada),
    string_lower(Entrada, EntradaLower),
    (   EntradaLower = "voltar"
    ->  Tabuleiro = voltar
    ;   converter_entrada(EntradaLower, Valor)
    ->  Num1 is Num + 1,
        solicitar_posicoes(Num1, [Valor|TabAcc], Tabuleiro)
    ;   writeln('  [ERRO] Use x, o, ou v. Tente novamente.'),
        solicitar_posicoes(Num, TabAcc, Tabuleiro)
    ).

% ----------------------------------------------------------------------------
% converter_entrada(+Entrada, -Valor)
%   Converte a entrada textual do usuário para o valor interno.
% ----------------------------------------------------------------------------
converter_entrada("x", x).
converter_entrada("o", o).
converter_entrada("0", o).   % Aceita 0 (zero) como O
converter_entrada("v", v).
converter_entrada("", v).    % ENTER vazio = vazio

% ----------------------------------------------------------------------------
% analisar_e_aconselhar(+Tabuleiro)
%   Analisa o tabuleiro e apresenta a sugestão ao usuário.
% ----------------------------------------------------------------------------
analisar_e_aconselhar(Tabuleiro) :-
    exibir_tabuleiro(Tabuleiro),
    % Verificar se o jogo já terminou
    (   jogo_terminado(Tabuleiro, Resultado)
    ->  mostrar_resultado_analise(Resultado)
    ;   % Determinar de quem é a vez
        proximo_jogador(Tabuleiro, Jogador),
        format('~n  E a vez de: ~w~n', [Jogador]),
        % Buscar melhor jogada com explicação
        (   explicar_jogada(Tabuleiro, Jogador, Posicao, Explicacao)
        ->  nl,
            linha_fina,
            format('  >> SUGESTAO: Jogue na posicao ~w~n', [Posicao]),
            format('  >> Motivo: ~w~n', [Explicacao]),
            linha_fina,
            % Mostrar como ficaria o tabuleiro
            executar_jogada(Tabuleiro, Posicao, Jogador, TabFuturo),
            nl,
            writeln('  Como ficaria o tabuleiro:'),
            exibir_tabuleiro(TabFuturo)
        ;   writeln('  Nao ha jogadas disponiveis!')
        )
    ).

% ----------------------------------------------------------------------------
% mostrar_resultado_analise(+Resultado)
%   Mostra o resultado de uma análise de tabuleiro já terminado.
% ----------------------------------------------------------------------------
mostrar_resultado_analise(vitoria(x)) :-
    writeln('  >> Este jogo ja terminou: X venceu!').
mostrar_resultado_analise(vitoria(o)) :-
    writeln('  >> Este jogo ja terminou: O venceu!').
mostrar_resultado_analise(empate) :-
    writeln('  >> Este jogo ja terminou em empate!').

% ============================================================================
% MODO JOGO
% ============================================================================
% Neste modo, o usuário (X) joga contra o chatbot (O).
% X sempre começa.
% ============================================================================

% ----------------------------------------------------------------------------
% modo_jogo
%   Inicia uma partida: usuário (X) vs chatbot (O).
% ----------------------------------------------------------------------------
modo_jogo :-
    nl,
    linha_separadora,
    writeln('          MODO JOGO'),
    writeln('     Voce (X) vs Chatbot (O)'),
    linha_separadora,
    writeln('  Voce comeca! Boa sorte!'),
    nl,
    tabuleiro_inicial(Tab),
    exibir_tabuleiro(Tab),
    loop_jogo(Tab, x).

% ----------------------------------------------------------------------------
% loop_jogo(+Tabuleiro, +JogadorAtual)
%   Loop principal do modo jogo. Alterna entre jogadas do usuário (x)
%   e do chatbot (o). Verifica condições de término a cada jogada.
% ----------------------------------------------------------------------------
loop_jogo(Tabuleiro, _) :-
    jogo_terminado(Tabuleiro, Resultado), !,
    tratar_fim_jogo(Resultado, Tabuleiro).

loop_jogo(Tabuleiro, x) :-
    !, % Vez do usuário
    writeln('  --- Sua vez (X) ---'),
    obter_jogada_usuario(Tabuleiro, Posicao),
    (   Posicao = desistir
    ->  writeln('  Voce desistiu da partida.'),
        pausar
    ;   executar_jogada(Tabuleiro, Posicao, x, NovoTab),
        exibir_tabuleiro(NovoTab),
        loop_jogo(NovoTab, o)
    ).

loop_jogo(Tabuleiro, o) :-
    % Vez do chatbot
    writeln('  --- Minha vez (O) ---'),
    writeln('  Pensando...'),
    melhor_jogada(Tabuleiro, o, Posicao),
    format('  Eu jogo na posicao ~w!~n', [Posicao]),
    executar_jogada(Tabuleiro, Posicao, o, NovoTab),
    exibir_tabuleiro(NovoTab),
    loop_jogo(NovoTab, x).

% ----------------------------------------------------------------------------
% obter_jogada_usuario(+Tabuleiro, -Posicao)
%   Obtém uma jogada válida do usuário.
%   Repete até receber uma entrada válida ou 'desistir'.
% ----------------------------------------------------------------------------
obter_jogada_usuario(Tabuleiro, Posicao) :-
    writeln('  (Digite "sair" para desistir)'),
    write('  Sua jogada (1-9): '),
    read_line_to_string(user_input, Entrada),
    string_lower(Entrada, EntradaLower),
    (   (EntradaLower = "sair" ; EntradaLower = "desistir")
    ->  Posicao = desistir
    ;   number_string(Num, Entrada),
        integer(Num),
        jogada_valida(Tabuleiro, Num)
    ->  Posicao = Num
    ;   number_string(Num, Entrada),
        integer(Num),
        posicao_valida(Num),
        \+ posicao_livre(Tabuleiro, Num)
    ->  mensagem_erro(posicao_ocupada),
        obter_jogada_usuario(Tabuleiro, Posicao)
    ;   mensagem_erro(posicao_invalida),
        obter_jogada_usuario(Tabuleiro, Posicao)
    ).

% ----------------------------------------------------------------------------
% tratar_fim_jogo(+Resultado, +Tabuleiro)
%   Trata o fim de uma partida: exibe resultado e pergunta se quer jogar
%   novamente.
% ----------------------------------------------------------------------------
tratar_fim_jogo(vitoria(x), _) :-
    mensagem_vitoria(x),
    perguntar_jogar_novamente.

tratar_fim_jogo(vitoria(o), _) :-
    mensagem_vitoria(o),
    perguntar_jogar_novamente.

tratar_fim_jogo(empate, _) :-
    mensagem_empate,
    perguntar_jogar_novamente.

% ----------------------------------------------------------------------------
% perguntar_jogar_novamente
%   Pergunta se o usuário deseja jogar novamente.
% ----------------------------------------------------------------------------
perguntar_jogar_novamente :-
    write('  Deseja jogar novamente?'),
    solicitar_sim_nao(Resp),
    (   Resp = sim
    ->  modo_jogo
    ;   writeln('  Voltando ao menu principal...'),
        pausar
    ).
