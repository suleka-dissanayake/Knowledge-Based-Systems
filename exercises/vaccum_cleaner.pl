% An autonomous cleaning robot works in a hospital with two wards, A and B. It starts in ward A, and both wards are dirty. At each step it can clean the ward it is in, or move to the other ward.
% Represent the world as a state, list all possible actions, and find all action sequences (without repeating a state) that leave both wards clean. Which sequence uses the fewest actions?

move((a,dirty,B), (a,clean,B)).
move((b,A,dirty), (b,A,clean)).

move((a,A,B), (b,A,B)).
move((b,A,B), (a,A,B)).

goal((_,clean,clean)).

solve :-
    path((a,dirty,dirty), [(a,dirty,dirty)]).

path(S,_) :-
    goal(S),
    write('All rooms cleaned!').

path(S,Visited) :-
    move(S,Next),
    \+ member(Next,Visited),
    path(Next,[Next|Visited]).