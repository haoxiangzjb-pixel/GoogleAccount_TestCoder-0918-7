% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(sam, bob).
parent(tom, pat).
parent(pat, jim).
parent(mar, jim).
parent(mar, ann).
parent(jim, ken).

% 定义祖父关系：如果X是Y的父亲，Y是Z的父亲，则X是Z的祖父
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), male(X).

% 定义祖母关系：如果X是Y的母亲，Y是Z的父亲，则X是Z的祖母
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), female(X).

% 定义祖先关系：X是Z的祖先，如果X直接是Z的父母，或X是Z的父母的祖先
ancestor(X, Z) :- parent(X, Z).
ancestor(X, Z) :- parent(X, Y), ancestor(Y, Z).

% 定义性别（如果需要）
male(tom).
male(bob).
male(sam).
male(jim).
male(ken).

female(pat).
female(liz).
female(mar).
female(ann).