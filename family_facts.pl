% База фактов Prolog о семье
% Родители
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Мужчины
male(tom).
male(bob).
male(jim).

% Женщины
female(liz).
female(ann).
female(pat).

% Родственные связи
father(tom, bob).
father(tom, liz).
father(bob, ann).
father(bob, pat).
father(pat, jim).

mother(liz, bob).
mother(ann, bob).
mother(pat, ann).
mother(pat, pat).

% Дедушки и бабушки
grandparent(tom, ann).
grandparent(tom, pat).
grandparent(tom, jim).
grandparent(bob, jim).
grandparent(liz, ann).
grandparent(liz, pat).
grandparent(ann, jim).

% Брат и сестра
sibling(bob, liz).
sibling(ann, pat).