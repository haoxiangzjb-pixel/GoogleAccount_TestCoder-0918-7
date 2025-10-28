% База фактов о семье (Family facts database in Prolog)

% Предикаты для родителей и детей
parent(anna, bob).
parent(anna, clara).
parent(bob, diana).
parent(bob, evan).
parent(clara, fiona).
parent(david, bob).
parent(david, clara).
parent(elena, diana).
parent(elena, evan).
parent(frank, fiona).

% Предикаты для брака
married(anna, david).
married(david, anna).
married(bob, elena).
married(elena, bob).
married(frank, clara).
married(clara, frank).

% Предикаты для пола
male(bob).
male(david).
male(evan).
male(frank).

female(anna).
female(clara).
female(diana).
female(elena).
female(fiona).

% Правила для определения родственных связей
father(Father, Child) :- parent(Father, Child), male(Father).
mother(Mother, Child) :- parent(Mother, Child), female(Mother).
grandparent(GP, GC) :- parent(GP, X), parent(X, GC).
grandfather(GF, GC) :- grandparent(GF, GC), male(GF).
grandmother(GM, GC) :- grandparent(GM, GC), female(GM).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(Bro, Sib) :- sibling(Bro, Sib), male(Bro).
sister(Sis, Sib) :- sibling(Sis, Sib), female(Sis).