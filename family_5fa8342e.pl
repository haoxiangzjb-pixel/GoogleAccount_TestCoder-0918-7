% База фактов Prolog о семье

% Пол персонажей
male(alex).
male(bob).
male(charlie).
male(david).
female(eve).
female(alice).
female(clara).
female(diana).

% Отношения родитель-ребёнок
parent(alex, bob).
parent(alex, alice).
parent(eve, bob).
parent(eve, alice).
parent(bob, charlie).
parent(bob, clara).
parent(alice, david).
parent(alice, diana).
parent(charlie, eve). % Для демонстрации рекурсии в ancestor

% Правила вывода отношений

father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).

son(X, Y) :- parent(Y, X), male(X).
daughter(X, Y) :- parent(Y, X), female(X).

siblings(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

brother(X, Y) :- siblings(X, Y), male(X).
sister(X, Y) :- siblings(X, Y), female(X).

grandfather(X, Y) :- father(X, Z), parent(Z, Y).
grandmother(X, Y) :- mother(X, Z), parent(Z, Y).

ancestor(X, Y) :- parent(X, Y).
ancestor(X, Y) :- parent(X, Z), ancestor(Z, Y).
