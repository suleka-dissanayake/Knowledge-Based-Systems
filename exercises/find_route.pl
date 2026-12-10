% A courier company delivers parcels between towns connected by one-way roads: Colombo→Kandy, Kandy→Matale, Matale→Badulla, Colombo→Galle and Galle→Matara. A new one-way road from Badulla back to Colombo is opened. A driver at Colombo must reach Badulla.
% Find all possible routes from Colombo to Badulla. Explain what could go wrong with the original route rules after the new road is added, and modify the rules so the search always terminates.

road(colombo,kandy).
road(kandy,matale).
road(matale,badulla).
road(colombo,galle).
road(galle,matara).

route(X,Y,[X,Y]) :-
    road(X,Y).

route(X,Y,[X|Rest]) :-
    road(X,Z),
    route(Z,Y,Rest).

solve :-
    route(colombo,badulla,P),
    write(P).