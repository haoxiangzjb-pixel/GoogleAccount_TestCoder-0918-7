% 定义父子关系的基本事实
parent(john, mary).
parent(john, bob).
parent(mary, alice).
parent(mary, tom).
parent(bob, lisa).
parent(bob, jack).
parent(alice, sarah).
parent(tom, dave).

% 定义祖父母关系规则
% X 是 Z 的祖父母，如果 X 是 Y 的父母，且 Y 是 Z 的父母
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义祖母关系规则（女性祖父母）
grandmother(X, Z) :-
    grandparent(X, Z),
    female(X).

% 定义祖父关系规则（男性祖父母）
grandfather(X, Z) :-
    grandparent(X, Z),
    male(X).

% 定义性别事实
female(mary).
female(alice).
female(lisa).
female(sarah).

male(john).
male(bob).
male(tom).
male(jack).
male(dave).

% 测试示例
% ?- grandparent(john, alice).  % 应该返回 true
% ?- grandparent(mary, sarah).  % 应该返回 true
% ?- grandmother(john, alice).  % 应该返回 false
% ?- grandmother(mary, sarah).  % 应该返回 true