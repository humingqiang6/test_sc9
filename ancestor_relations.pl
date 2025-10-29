% 定义父子关系（示例事实）
parent(tom, bob).
parent(tom, liz).
parent(bob, pat).
parent(bob, jim).
parent(pat, ann).
parent(pat, ben).

% 定义祖孙关系
% 如果X是Y的父亲，Y是Z的父亲，则X是Z的祖父
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义祖先关系（更通用的版本，包括祖父母、曾祖父母等）
ancestor(X, Z) :- parent(X, Z).
ancestor(X, Z) :- parent(X, Y), ancestor(Y, Z).