% A campus shuttle network connects the Library (a), Hostel (b), Canteen (c), Lab (d) and Gate (e) by one-way shuttle links a→b, a→c, b→d, c→d and d→e. A student at the Library wants to reach the Gate using the fewest shuttle rides.
% Show how a breadth-first search explores the network level by level, giving the contents of the queue at each step. State the shortest route(s) found and explain why breadth-first search guarantees the fewest rides.

edge(a,b).
edge(a,c).
edge(b,d).
edge(c,d).
edge(d,e).

bfs(Start,Goal,Path) :-
    bfs([[Start]],Goal,Rev),
    reverse(Rev,Path).

bfs([[Goal|Rest]|_],Goal,[Goal|Rest]).

bfs([[X|Rest]|Queue],Goal,Path) :-
    findall([Y,X|Rest],
       (edge(X,Y), \+ member(Y,[X|Rest])),
       New),
    append(Queue,New,Q1),
    bfs(Q1,Goal,Path).

solve :-
    bfs(a,e,P),
    write(P).