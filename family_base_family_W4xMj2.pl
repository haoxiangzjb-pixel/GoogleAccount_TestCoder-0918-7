% База фактов о семье
% Родительские отношения: parent(X, Y) означает, что X - родитель Y
parent(anna, bob).
parent(anna, clara).
parent(john, bob).
parent(john, clara).
parent(bob, dave).
parent(bob, eve).
parent(clara, fred).

% Брачные отношения: married(X, Y) означает, что X и Y - супруги
married(anna, john).
married(john, anna).

% Гендерные отношения: female(X) и male(X)
female(anna).
male(john).
male(bob).
female(clara).
male(dave).
female(eve).
male(fred).

% Правила
father(X, Y) :- male(X), parent(X, Y).
mother(X, Y) :- female(X), parent(X, Y).
son(X, Y) :- male(X), parent(Y, X).
daughter(X, Y) :- female(X), parent(Y, X).
grandfather(X, Z) :- male(X), parent(X, Y), parent(Y, Z).
grandmother(X, Z) :- female(X), parent(X, Y), parent(Y, Z).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- male(X), sibling(X, Y).
sister(X, Y) :- female(X), sibling(X, Y).
