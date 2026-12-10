% A data centre archives four stacked storage boxes of different sizes on shelf A. They must be moved to shelf C using shelf B as a temporary spot. Only one box can be moved at a time, and a larger box may never be placed on a smaller one.
% Give the sequence of moves for 3 boxes, derive the general formula for the minimum number of moves for N boxes, and calculate how long the 4-box job takes if each move takes 45 seconds.

hanoi(0, _, _, _, 0) :- !.

hanoi(N, From, To, Aux, Moves) :-
    N > 0,
    N1 is N - 1,
    hanoi(N1, From, Aux, To, M1),
    hanoi(N1, Aux, To, From, M2),
    Moves is M1 + M2 + 1.

hanoi_print(0, _, _, _) :- !.
hanoi_print(N, From, To, Aux) :-
    N > 0,
    N1 is N - 1,
    hanoi_print(N1, From, Aux, To),
    write('Move disk '), write(N),
    write(' from '), write(From),
    write(' to '), write(To), nl,
    hanoi_print(N1, Aux, To, From).
