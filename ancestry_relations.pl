% 定义父子关系的基本事实
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父关系规则
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 定义祖母关系规则
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义孙子/孙女关系规则
grandchild(X, Z) :-
    parent(Z, Y),
    parent(Y, X).

% 定义男性
male(tom).
male(bob).
male(jim).

% 定义女性
female(liz).
female(ann).
female(pat).