% 定义父子关系的基本事实
parent(john, mary).
parent(john, bob).
parent(mary, alice).
parent(mary, tom).
parent(bob, lisa).
parent(bob, sam).
parent(alice, kate).
parent(tom, mike).
parent(lisa, jenny).
parent(sam, dave).

% 定义祖孙关系规则
% 祖父关系：X是Z的祖父，如果X是Y的父亲且Y是Z的父亲，或者X是Y的父亲且Y是Z的母亲
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 祖母关系：X是Z的祖母，如果X是Y的母亲且Y是Z的父亲，或者X是Y的母亲且Y是Z的母亲
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 祖先关系（更通用的定义）：X是Z的祖先，如果X直接是Z的父母，或者X是Z的间接祖先
ancestor(X, Z) :-
    parent(X, Z).

ancestor(X, Z) :-
    parent(X, Y),
    ancestor(Y, Z).

% 祖父或祖母关系（统称祖辈）：X是Z的祖辈，如果X是Y的父母且Y是Z的父母
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义性别
male(john).
male(bob).
male(tom).
male(sam).
male(mike).
male(dave).

female(mary).
female(alice).
female(lisa).
female(kate).
female(jenny).