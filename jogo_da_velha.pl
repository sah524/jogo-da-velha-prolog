% ==============================================================================
% TRABALHO FINAL - INTELIGÊNCIA ARTIFICIAL I
% TEMA: JOGO DA VELHA BASEADO EM IA (BUSCA EM ESPAÇO DE ESTADOS)
% LINGUAGEM: SWI-PROLOG
% ==============================================================================

% ------------------------------------------------------------------------------
% 1. ESTADO INICIAL E OBJETIVO
% ------------------------------------------------------------------------------
estado_inicial(estado([], x)).

estado_objetivo(estado(Tabuleiro, _)) :-
    jogo_terminado(Tabuleiro).

% ------------------------------------------------------------------------------
% 2. FATOS DO DOMÍNIO
% ------------------------------------------------------------------------------
posicao(1). posicao(2). posicao(3).
posicao(4). posicao(5). posicao(6).
posicao(7). posicao(8). posicao(9).

linha(1, 2, 3).
linha(4, 5, 6).
linha(7, 8, 9).
linha(1, 4, 7).
linha(2, 5, 8).
linha(3, 6, 9).
linha(1, 5, 9).
linha(3, 5, 7).

oponente(x, o).
oponente(o, x).

jogador(x).
jogador(o).

% ------------------------------------------------------------------------------
% 3. REGRAS BÁSICAS DO JOGO
% ------------------------------------------------------------------------------
ocupada(Posicao, Tabuleiro) :- membro(Posicao-_, Tabuleiro).

jogada_valida(Tabuleiro, Posicao) :-
    posicao(Posicao),
    \+ ocupada(Posicao, Tabuleiro).

marca(Jogador, Posicao, Tabuleiro) :- membro(Posicao-Jogador, Tabuleiro).

vence(Jogador, Tabuleiro) :-
    linha(P1, P2, P3),
    marca(Jogador, P1, Tabuleiro),
    marca(Jogador, P2, Tabuleiro),
    marca(Jogador, P3, Tabuleiro).

tabuleiro_cheio(Tabuleiro) :- length(Tabuleiro, 9).

empate(Tabuleiro) :-
    tabuleiro_cheio(Tabuleiro),
    \+ vence(x, Tabuleiro),
    \+ vence(o, Tabuleiro).

jogo_terminado(Tabuleiro) :- vence(x, Tabuleiro), !.
jogo_terminado(Tabuleiro) :- vence(o, Tabuleiro), !.
jogo_terminado(Tabuleiro) :- empate(Tabuleiro), !.

fazer_jogada(Tabuleiro, Jogador, Posicao, [Posicao-Jogador | Tabuleiro]) :-
    jogada_valida(Tabuleiro, Posicao).

jogadas_disponiveis([], _, []).
jogadas_disponiveis([P|Resto], T, [P|Jogadas]) :-
    \+ ocupada(P, T), !,
    jogadas_disponiveis(Resto, T, Jogadas).
jogadas_disponiveis([P|Resto], T, Jogadas) :-
    ocupada(P, T), !,
    jogadas_disponiveis(Resto, T, Jogadas).

membro(X, [X|_]).
membro(X, [_|Resto]) :- membro(X, Resto).

% ------------------------------------------------------------------------------
% 4. GERAÇÃO DE SUCESSORES
% ------------------------------------------------------------------------------
sucessor(estado(Tabuleiro, Jogador), estado(NovoTabuleiro, ProximoJogador)) :-
    posicao(Posicao),
    fazer_jogada(Tabuleiro, Jogador, Posicao, NovoTabuleiro),
    oponente(Jogador, ProximoJogador).

% ------------------------------------------------------------------------------
% 5. ESTRATÉGIAS DE BUSCA EM ESPAÇO DE ESTADOS
% ------------------------------------------------------------------------------

% --- BUSCA EM PROFUNDIDADE (DFS) ---
dfs(Estado, [Estado]) :- 
    estado_objetivo(Estado), !.

dfs(EstadoAtual, [EstadoAtual|Caminho]) :-
    sucessor(EstadoAtual, ProximoEstado),
    dfs(ProximoEstado, Caminho).

% --- BUSCA EM LARGURA (BFS) ---
bfs(EstadoInicial, Caminho) :- 
    bfs_fila([[EstadoInicial]], Caminho).

bfs_fila([[EstadoAtual|CaminhoInvertido]|_], CaminhoFinal) :-
    estado_objetivo(EstadoAtual),
    reverse([EstadoAtual|CaminhoInvertido], CaminhoFinal), !.

bfs_fila([[EstadoAtual|CaminhoInvertido]|OutrosCaminhos], CaminhoFinal) :-
    findall([ProximoEstado, EstadoAtual | CaminhoInvertido],
            sucessor(EstadoAtual, ProximoEstado),
            NovosCaminhos),
    append(OutrosCaminhos, NovosCaminhos, NovaFila),
    bfs_fila(NovaFila, CaminhoFinal).

% ------------------------------------------------------------------------------
% 6. INTERFACE VISUAL EXCLUSIVA PARA RELATÓRIO
% ------------------------------------------------------------------------------
desenhar_partida(Caminho) :-
    write('--- INICIO DA PARTIDA ---'), nl,
    maplist(desenhar_estado, Caminho),
    write('--- FIM DA PARTIDA ---'), nl.

desenhar_estado(estado(Tabuleiro, _)) :-
    desenhar_tabuleiro(Tabuleiro).

desenhar_tabuleiro(T) :-
    nl,
    exibir_casa(1, T), write(' | '), exibir_casa(2, T), write(' | '), exibir_casa(3, T), nl,
    write('-----------'), nl,
    exibir_casa(4, T), write(' | '), exibir_casa(5, T), write(' | '), exibir_casa(6, T), nl,
    write('-----------'), nl,
    exibir_casa(7, T), write(' | '), exibir_casa(8, T), write(' | '), exibir_casa(9, T), nl, nl.

exibir_casa(P, T) :- member(P-J, T), !, write(' '), write(J), write(' ').
exibir_casa(_, _) :- write('   ').