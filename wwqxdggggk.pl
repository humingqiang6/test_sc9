% 祖孙关系判断的Prolog规则

% 基础父子关系定义
parent(john, bob).
parent(bob, alice).
parent(bob, charlie).
parent(charlie, david).

% 递归定义祖孙关系
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义祖父和孙女关系
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), male(X).

% 定义祖母和孙女关系
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), female(X).

% 性别定义
male(john).
male(bob).
male(charlie).
male(david).
female(alice).

% 测试查询示例:
% ?- grandparent(john, X).  % john的孙子女是谁?
% ?- grandfather(john, X).  % john的孙子是谁?
% ?- grandmother(john, X).  % john的孙女是谁?