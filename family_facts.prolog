% База фактов Prolog о семье

% Предикаты для родителей
parent(pam, bob).
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Предикаты для женщин
female(pam).
female(liz).
female(ann).
female(pat).

% Предикаты для мужчин
male(tom).
male(bob).
male(jim).

% Предикат для брака
married(tom, pam).

% Правила для других отношений
mother(M, C) :- parent(M, C), female(M).
father(F, C) :- parent(F, C), male(F).
grandparent(G, C) :- parent(G, X), parent(X, C).
grandmother(G, C) :- grandparent(G, C), female(G).
grandfather(G, C) :- grandparent(G, C), male(G).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.