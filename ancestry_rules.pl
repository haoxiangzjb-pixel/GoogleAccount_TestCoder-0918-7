% 定义父子关系的基本事实
parent(tom, bob).
parent(bob, liz).
parent(bob, pat).
parent(pat, ann).
parent(pat, jim).
parent(mary, bob).
parent(mary, ann).

% 定义祖先关系的规则
ancestor(X, Y) :- parent(X, Y).
ancestor(X, Y) :- parent(X, Z), ancestor(Z, Y).

% 定义祖孙关系的规则
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
greatgrandparent(X, Z) :- parent(X, Y), grandparent(Y, Z).

% 查询示例:
% ?- grandparent(tom, liz).  % 应该返回 true
% ?- ancestor(tom, ann).     % 应该返回 true
% ?- greatgrandparent(tom, ann).  % 应该返回 true