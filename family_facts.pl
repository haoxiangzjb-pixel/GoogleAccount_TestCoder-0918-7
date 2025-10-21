% Family facts database in Prolog

% Parents
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Mother relationships
mother(eve, tom).
mother(ann, pat).
mother(liz, eve).

% Father relationships
father(tom, bob).
father(tom, liz).
father(bob, ann).
father(bob, pat).
father(pat, jim).

% Gender facts
male(tom).
male(bob).
male(jim).
female(eve).
female(liz).
female(ann).
female(pat).

% Grandparent relationships
grandparent(tom, ann).
grandparent(tom, pat).
grandparent(tom, eve).
grandparent(bob, jim).

% Sibling relationships
sibling(bob, liz).
sibling(ann, pat).

% Spouse relationships
spouse(tom, eve).
spouse(eve, tom).
spouse(bob, ann).
spouse(ann, bob).
spouse(pat, jim).
spouse(jim, pat).

% Rules
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandfather(X, Z) :- grandparent(X, Z), male(X).
grandmother(X, Z) :- grandparent(X, Z), female(X).
uncle(X, Z) :- parent(Y, Z), sibling(Y, X), male(X).
aunt(X, Z) :- parent(Y, Z), sibling(Y, X), female(X).