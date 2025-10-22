% База фактов о семье (Family facts database in Prolog)

% Мужчины
male(иван).
male(пётр).
male(сергей).
male(андрей).
male(виталий).
male(олег).

% Женщины
female(мария).
female(ольга).
female(анна).
female(екатерина).
female(татьяна).
female(юлия).

% Родители (parent/2: parent(родитель, ребёнок))
parent(иван, пётр).
parent(иван, ольга).
parent(мария, пётр).
parent(мария, ольга).
parent(пётр, анна).
parent(пётр, сергей).
parent(ольга, анна).
parent(ольга, сергей).
parent(андрей, екатерина).
parent(екатерина, виталий).
parent(екатерина, юлия).
parent(олег, виталий).
parent(олег, юлия).

% Браки (married/2: married(супруг1, супруг2))
married(иван, мария).
married(пётр, анна).
married(андрей, екатерина).
married(виталий, татьяна).

% Правила
father(Father, Child) :- male(Father), parent(Father, Child).
mother(Mother, Child) :- female(Mother), parent(Mother, Child).
grandfather(Grandfather, Grandchild) :- male(Grandfather), parent(Grandfather, X), parent(X, Grandchild).
grandmother(Grandmother, Grandchild) :- female(Grandmother), parent(Grandmother, X), parent(X, Grandchild).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- male(X), sibling(X, Y).
sister(X, Y) :- female(X), sibling(X, Y).