% База фактов Prolog о семье

% Мужчины
male(иван).
male(пётр).
male(сергей).
male(андрей).
male(михаил).

% Женщины
female(мария).
female(анна).
female(ольга).
female(екатерина).
female(дарья).

% Родительские отношения
parent(иван, пётр).
parent(иван, ольга).
parent(мария, пётр).
parent(мария, ольга).
parent(пётр, андрей).
parent(пётр, екатерина).
parent(анна, андрей).
parent(анна, екатерина).
parent(сергей, миша).
parent(ольга, миша).
parent(дарья, сергей).

% Предикаты для определения отца и матери
father(Father, Child) :- male(Father), parent(Father, Child).
mother(Mother, Child) :- female(Mother), parent(Mother, Child).

% Предикат для определения братьев и сестёр
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% Предикат для определения брата
brother(Brother, Person) :- male(Brother), sibling(Brother, Person).

% Предикат для определения сестры
sister(Sister, Person) :- female(Sister), sibling(Sister, Person).

% Предикат для определения дедушки
grandfather(Grandfather, Grandchild) :- male(Grandfather), parent(Grandfather, X), parent(X, Grandchild).

% Предикат для определения бабушки
grandmother(Grandmother, Grandchild) :- female(Grandmother), parent(Grandmother, X), parent(X, Grandchild).