% A university wants to place 4 security guards on a 4×4 grid of courtyards. A guard can see along their row, their column and both diagonals, and no two guards may be able to see each other.
% Find all valid placements of the guards. Show how you represent a placement, how you test whether it is safe, and how many candidate placements a generate-and-test approach must examine.

solve :-
    permutation([1,2,3,4], Q),
    safe(Q).

safe([]).

safe([Q|Rest]) :-
    safe(Rest),
    check(Q,Rest,1).

check(_,[],_).

check(Q,[R|Rest],D) :-
    Q-R =\= D,
    R-Q =\= D,
    D1 is D+1,
    check(Q,Rest,D1).