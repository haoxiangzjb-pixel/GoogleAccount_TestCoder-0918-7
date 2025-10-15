% База фактов о семье (Family facts database in Prolog)

% Мужчины
male(alex).
male(bob).
male(charlie).
male(david).
male(edward).

% Женщины
female(anna).
female(beth).
female(clara).
female(diana).
female(elena).

% Родители (parent(Child, Parent))
parent(bob, alex).
parent(bob, anna).
parent(clara, alex).
parent(clara, anna).
parent(david, bob).
parent(david, beth).
parent(elena, bob).
parent(elena, beth).

% Браки (married(Person1, Person2))
married(alex, anna).
married(bob, beth).
married(charlie, diana).

% Правила

% Отец - это родитель мужского пола
father(Child, Father) :-
    parent(Child, Father),
    male(Father).

% Мать - это родитель женского пола
mother(Child, Mother) :-
    parent(Child, Mother),
    female(Mother).

% Брат - это мужчина, имеющий общих родителей
brother(Person, Brother) :-
    male(Brother),
    father(Person, Father),
    father(Brother, Father),
    mother(Person, Mother),
    mother(Brother, Mother),
    Person \= Brother.

% Сестра - это женщина, имеющая общих родителей
sister(Person, Sister) :-
    female(Sister),
    father(Person, Father),
    father(Sister, Father),
    mother(Person, Mother),
    mother(Sister, Mother),
    Person \= Sister.

% Дедушка - это отец родителя
grandfather(Grandchild, Grandfather) :-
    parent(Grandchild, Parent),
    father(Parent, Grandfather).

% Бабушка - это мать родителя
grandmother(Grandchild, Grandmother) :-
    parent(Grandchild, Parent),
    mother(Parent, Grandmother).

% Дядя - это брат родителя или муж тети
uncle(Child, Uncle) :-
    parent(Child, Parent),
    brother(Parent, Uncle).

uncle(Child, Uncle) :-
    parent(Child, Parent),
    sister(Parent, Aunt),
    married(Uncle, Aunt).

% Тетя - это сестра родителя или жена дяди
aunt(Child, Aunt) :-
    parent(Child, Parent),
    sister(Parent, Aunt).

aunt(Child, Aunt) :-
    parent(Child, Parent),
    brother(Parent, Uncle),
    married(Uncle, Aunt).

% Двоюродный брат
cousin(Child1, Child2) :-
    parent(Child1, Parent1),
    parent(Child2, Parent2),
    (brother(Parent1, Parent2); sister(Parent1, Parent2)).

% Сын
son(Child, Parent) :-
    parent(Child, Parent),
    male(Child).

% Дочь
daughter(Child, Parent) :-
    parent(Child, Parent),
    female(Child).