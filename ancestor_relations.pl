% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(sue, bob).
parent(jim, kate).
parent(kate, ann).
parent(ann, sam).

% 定义祖父关系：X是Z的祖父，如果X是Y的父亲，且Y是Z的父亲
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), male(X).

% 定义祖母关系：X是Z的祖母，如果X是Y的母亲，且Y是Z的母亲
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), female(X).

% 定义祖孙关系：X是Z的祖父母，如果X是Y的父/母，且Y是Z的父/母
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义祖先关系：X是Z的祖先，如果X直接是Z的父/母
ancestor(X, Z) :- parent(X, Z).
% 定义祖先关系：X是Z的祖先，如果X是Y的祖先，且Y是Z的父/母
ancestor(X, Z) :- ancestor(X, Y), parent(Y, Z).

% 定义性别（用于祖父/祖母关系）
male(tom).
male(bob).
male(jim).
male(sam).

female(sue).
female(liz).
female(kate).
female(ann).