% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(liz, sarah).
parent(john, mary).
parent(mary, ann).
parent(ann, kate).

% 定义祖父关系规则：X是Z的祖父，如果X是Y的父亲，且Y是Z的父亲
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 定义祖母关系规则：X是Z的祖母，如果X是Y的母亲，且Y是Z的母亲
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义祖父或祖母关系（统称祖父母关系）
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 辅助谓词定义性别
male(tom).
male(bob).
male(john).

female(liz).
female(mary).
female(ann).
female(sarah).
female(kate).

% 祖孙关系规则（不区分性别）
grandchild(X, Z) :-  % X是Z的孙子/孙女（X是Z的子女的子女）
    parent(Z, Y),
    parent(Y, X).

% 可以通过查询grandparent/2, grandfather/2, grandmother/2, grandchild/2来测试关系