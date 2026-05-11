% Факты о поле (gender)
% gender(имя, пол).
gender(alex, male).
gender(maria, female).
gender(ivan, male).
gender(anna, female).
gender(petr, male).
gender(elena, female).
gender(dmitry, male).
gender(olga, female).

% Факты о родительских связях
% parent(родитель, ребенок).
parent(alex, ivan).
parent(maria, ivan).
parent(alex, anna).
parent(maria, anna).
parent(petr, alex).
parent(elena, alex).
parent(petr, olga).
parent(elena, olga).
parent(ivan, dmitry).
parent(anna, dmitry).

% Правила вывода отношений

% father(Отец, Ребенок) - отец является родителем мужского пола
father(Father, Child) :-
    parent(Father, Child),
    gender(Father, male).

% mother(Мать, Ребенок) - мать является родителем женского пола
mother(Mother, Child) :-
    parent(Mother, Child),
    gender(Mother, female).

% son(Сын, Родитель) - сын мужского пола
son(Son, Parent) :-
    parent(Parent, Son),
    gender(Son, male).

% daughter(Дочь, Родитель) - дочь женского пола
daughter(Daughter, Parent) :-
    parent(Parent, Daughter),
    gender(Daughter, female).

% siblings(Брат/Сестра1, Брат/Сестра2) - общие родители
siblings(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

% brother(Брат, Человек) - брат мужского пола
brother(Brother, Person) :-
    siblings(Brother, Person),
    gender(Brother, male).

% sister(Сестра, Человек) - сестра женского пола
sister(Sister, Person) :-
    siblings(Sister, Person),
    gender(Sister, female).

% grandfather(Дедушка, Внук)
grandfather(Grandfather, Grandchild) :-
    father(Grandfather, Parent),
    parent(Parent, Grandchild).

% grandmother(Бабушка, Внук)
grandmother(Grandmother, Grandchild) :-
    mother(Grandmother, Parent),
    parent(Parent, Grandchild).

% ancestor(Предок, Потомок)
ancestor(Ancestor, Descendant) :-
    parent(Ancestor, Descendant).
ancestor(Ancestor, Descendant) :-
    parent(Ancestor, Intermediate),
    ancestor(Intermediate, Descendant).
