% Family facts in Prolog
% Parents and their children
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Gender facts
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).

% Derived relationships
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandfather(X, Z) :- grandparent(X, Z), male(X).
grandmother(X, Z) :- grandparent(X, Z), female(X).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% Additional facts about family members
age(tom, 65).
age(bob, 40).
age(liz, 38).
age(ann, 15).
age(pat, 12).
age(jim, 8).

% Marriage facts
married(tom, lisa).  % Adding a spouse for tom