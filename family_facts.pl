% База фактов о семье

% Мужчины
male(иван).
male(пётр).
male(семён).
male(андрей).
male(владимир).
male(фёдор).

% Женщины
female(мария).
female(анна).
female(екатерина).
female(ольга).
female(дарья).
female(александра).

% Родители и дети
% Иван и Мария - родители Петра
parent(иван, пётр).
parent(мария, пётр).
parent(иван, екатерина).
parent(мария, екатерина).

% Пётр и Анна - родители Андрея и Ольги
parent(пётр, андрей).
parent(анна, андрей).
parent(пётр, ольга).
parent(анна, ольга).

% Семён и Александра - родители Владимира и Дарьи
parent(семён, владимир).
parent(александра, владимир).
parent(семён, дарья).
parent(александра, дарья).

% Фёдор - родитель Семёна
parent(фёдор, семён).

% Правила
father(Father, Child) :-
    male(Father),
    parent(Father, Child).

mother(Mother, Child) :-
    female(Mother),
    parent(Mother, Child).

grandfather(Grandfather, Grandchild) :-
    parent(Parent, Grandchild),
    parent(Grandfather, Parent),
    male(Grandfather).

grandmother(Grandmother, Grandchild) :-
    parent(Parent, Grandchild),
    parent(Grandmother, Parent),
    female(Grandmother).

sibling(X, Y) :-
    parent(Z, X),
    parent(Z, Y),
    X \= Y.

brother(Brother, Sibling) :-
    male(Brother),
    sibling(Brother, Sibling).

sister(Sister, Sibling) :-
    female(Sister),
    sibling(Sister, Sibling).