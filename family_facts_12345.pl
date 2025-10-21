% База фактов Prolog о семье

% Предикаты для родителей
parent(anna, maria).
parent(anna, ivan).
parent(petr, maria).
parent(petr, ivan).
parent(maria, elena).
parent(maria, alexei).
parent(ivan, oksana).
parent(ivan, dmitri).
parent(ivan, svetlana).
parent(elena, ksenia).
parent(alexei, andrei).
parent(dmitri, tatiana).
parent(dmitri, pavel).

% Предикаты для бабушек и дедушек
grandparent(anna, elena).
grandparent(anna, alexei).
grandparent(anna, oksana).
grandparent(anna, dmitri).
grandparent(anna, svetlana).
grandparent(petr, elena).
grandparent(petr, alexei).
grandparent(petr, oksana).
grandparent(petr, dmitri).
grandparent(petr, svetlana).
grandparent(maria, ksenia).
grandparent(maria, andrei).
grandparent(ivan, tatiana).
grandparent(ivan, pavel).

% Пол
female(anna).
female(maria).
female(elena).
female(oksana).
female(svetlana).
female(ksenia).
female(tatiana).

male(petr).
male(ivan).
male(alexei).
male(dmitri).
male(andrei).
male(pavel).

% Браки
married(anna, petr).
married(maria, ivan).

% Предикаты для детей
child(maria, anna).
child(maria, petr).
child(ivan, anna).
child(ivan, petr).
child(elena, maria).
child(alexei, maria).
child(oksana, ivan).
child(dmitri, ivan).
child(svetlana, ivan).
child(ksenia, elena).
child(andrei, alexei).
child(tatiana, dmitri).
child(pavel, dmitri).

% Предикаты для братьев и сестер
sibling(maria, ivan).
sibling(ivan, maria).
sibling(elena, alexei).
sibling(alexei, elena).
sibling(oksana, dmitri).
sibling(dmitri, oksana).
sibling(oksana, svetlana).
sibling(svetlana, oksana).
sibling(dmitri, svetlana).
sibling(svetlana, dmitri).

% Предикаты для бабушек и дедушек (обратные связи)
grandchild(elena, anna).
grandchild(alexei, anna).
grandchild(oksana, anna).
grandchild(dmitri, anna).
grandchild(svetlana, anna).
grandchild(elena, petr).
grandchild(alexei, petr).
grandchild(oksana, petr).
grandchild(dmitri, petr).
grandchild(svetlana, petr).