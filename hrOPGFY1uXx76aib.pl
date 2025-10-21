% Prolog rules for grandparent-grandchild relationship

% Define parent relationship (example facts)
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Grandparent rule: X is a grandparent of Z if X is a parent of Y and Y is a parent of Z
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% Additional helper rules for completeness
grandfather(X, Z) :- grandparent(X, Z), male(X).
grandmother(X, Z) :- grandparent(X, Z), female(X).

% Example gender facts for completeness
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).