% 定义父子/父女关系
parent(tom, bob).
parent(tom, liz).
parent(bob, pat).
parent(bob, jim).
parent(liz, ann).
parent(liz, ben).

% 定义祖父/祖母关系
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义孙子/孙女关系（祖孙关系）
grandchild(Z, X) :- grandparent(X, Z).

% 也可以直接定义孙子/孙女关系
grandson(X, Y) :- grandparent(Y, X), male(X).
granddaughter(X, Y) :- grandparent(Y, X), female(X).

% 性别定义（可选）
male(tom).
male(bob).
male(jim).
male(ben).

female(liz).
female(pat).
female(ann).