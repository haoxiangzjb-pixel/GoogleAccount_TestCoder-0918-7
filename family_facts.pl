% База фактов о семье (Family facts database in Prolog)

% Предикаты для родителей
parent(anna, maria).
parent(anna, ivan).
parent(petr, maria).
parent(petr, ivan).
parent(maria, dmitriy).
parent(maria, ekaterina).
parent(ivan, alexei).
parent(ivan, olga).
parent(dmitriy, svetlana).
parent(alexei, mikhail).
parent(alexei, natalia).

% Предикаты для брака
married(anna, petr).
married(maria, sergey).
married(ivan, elena).
married(dmitriy, nina).
married(alexei, tatyana).

% Пол
male(petr).
male(ivan).
male(dmitriy).
male(alexei).
male(mikhail).
female(anna).
female(maria).
female(ekaterina).
female(olga).
female(svetlana).
female(natalia).
female(elena).
female(nina).
female(tatyana).

% Предикаты для детей (обратные связи родителей)
child(maria, anna).
child(maria, petr).
child(ivan, anna).
child(ivan, petr).
child(dmitriy, maria).
child(ekaterina, maria).
child(alexei, ivan).
child(olga, ivan).
child(svetlana, dmitriy).

% Бабушки и дедушки
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandmother(X, Z) :- grandparent(X, Z), female(X).
grandfather(X, Z) :- grandparent(X, Z), male(X).

% Братья и сестры
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).

% Дяди и тети
uncle(X, Z) :- parent(Y, Z), sibling(X, Y), male(X).
aunt(X, Z) :- parent(Y, Z), sibling(X, Y), female(X).

% Внуки и бабушки/дедушки
grandchild(X, Z) :- grandparent(Z, X).