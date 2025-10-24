% База фактов о семье в Prolog
% Факты о родителях и детях
parent(anna, bob).
parent(anna, cathy).
parent(bob, dave).
parent(bob, eve).
parent(cathy, frank).
parent(cathy, grace).
parent(dave, hank).
parent(dave, iris).

% Факты о муже и жене
spouse(anna, charlie).
spouse(charlie, anna).
spouse(bob, diana).
spouse(diana, bob).
spouse(cathy, edward).
spouse(edward, cathy).
spouse(dave, fiona).
spouse(fiona, dave).

% Определение предикатов для родственных связей
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).

% Факты о поле
male(charlie).
male(bob).
male(edward).
male(dave).
male(frank).
male(hank).

female(anna).
female(cathy).
female(diana).
female(eve).
female(grace).
female(fiona).
female(iris).

% Правила для определения братьев и сестер
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).

% Правила для определения дедушек и бабушек
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandfather(X, Z) :- grandparent(X, Z), male(X).
grandmother(X, Z) :- grandparent(X, Z), female(X).

% Правила для определения дядь и тетей
aunt(X, Z) :- parent(Y, Z), sister(X, Y).
uncle(X, Z) :- parent(Y, Z), brother(X, Y).

% Правила для определения кузенов
cousin(X, Y) :- parent(Z, X), parent(W, Y), sibling(Z, W).