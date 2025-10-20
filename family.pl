parent(john, mary).
parent(mary, susan).

grandparent(X, Y) :- parent(X, Z), parent(Z, Y).

parent(john, mike).
parent(mike, linda).
parent(susan, tom).
parent(susan, emma).

sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
ancestor(X, Y) :- parent(X, Y).
ancestor(X, Y) :- parent(X, Z), ancestor(Z, Y).