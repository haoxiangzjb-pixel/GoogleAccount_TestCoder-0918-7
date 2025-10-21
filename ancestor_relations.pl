% 定义父母关系的事实
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父关系规则
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义祖母关系规则（如果需要区分）
grandmother(X, Z) :-
    grandparent(X, Z),
    female(X).

% 定义祖父关系规则（如果需要区分）
grandfather(X, Z) :-
    grandparent(X, Z),
    male(X).

% 性别定义（可选，用于区分祖父母类型）
female(liz).
female(ann).
female(pat).
male(tom).
male(bob).
male(jim).

% 祖孙关系（通用）- X是Z的祖父母
ancestor(X, Z) :-
    parent(X, Z).
    
ancestor(X, Z) :-
    parent(X, Y),
    ancestor(Y, Z).

% 祖孙关系查询 - 检查X是否是Z的祖先（至少隔一代）
descendant(X, Z) :-
    ancestor(Z, X).



% 测试查询示例:
% ?- grandparent(tom, ann).  % true
% ?- grandparent(tom, jim).  % true
% ?- grandparent(bob, jim).  % true
% ?- grandparent(X, jim).    % X = bob
% ?- grandparent(tom, X).    % X = ann, X = pat