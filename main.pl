% ============================================================================
% main.pl - Arquivo Principal / Ponto de Entrada
% ============================================================================
% Este arquivo carrega todos os módulos do sistema e define o ponto
% de entrada principal do chatbot.
%
% Para executar o chatbot:
%   $ swipl main.pl
%   ?- main.
%
% Ou diretamente pelo terminal:
%   $ swipl -g main -t halt main.pl
%
% Estrutura do Projeto:
%   main.pl       - Este arquivo (ponto de entrada)
%   tabuleiro.pl  - Lógica do jogo (tabuleiro, vitória, empate)
%   ia.pl         - Inteligência artificial / heurísticas
%   interface.pl  - Interface ASCII (menus, exibição)
%   chatbot.pl    - Controle de fluxo do chatbot
%
% Projeto acadêmico - Engenharia da Computação
% ============================================================================

% ----------------------------------------------------------------------------
% Carregamento dos Módulos
%   A ordem de carregamento respeita as dependências entre módulos.
% ----------------------------------------------------------------------------

% Módulo de lógica do tabuleiro (base, sem dependências)
:- ensure_loaded(tabuleiro).

% Módulo de IA/heurísticas (depende de tabuleiro)
:- ensure_loaded(ia).

% Módulo de interface ASCII (depende de tabuleiro)
:- ensure_loaded(interface).

% Módulo principal do chatbot (depende de todos os anteriores)
:- ensure_loaded(chatbot).

% ----------------------------------------------------------------------------
% main
%   Ponto de entrada principal do programa.
%   Chama o inicializador do chatbot.
% ----------------------------------------------------------------------------
main :-
    iniciar_chatbot.

% ----------------------------------------------------------------------------
% Inicialização automática ao carregar o arquivo
%   Descomente a linha abaixo se quiser que o chatbot inicie
%   automaticamente ao carregar main.pl:
% ----------------------------------------------------------------------------
% :- initialization(main).
