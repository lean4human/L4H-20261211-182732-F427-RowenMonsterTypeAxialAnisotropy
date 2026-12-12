# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Anisotropic generating axes in Monster-type axial algebras

## Original statement

    Let $F$ be any field of characteristic different from two and let $\alpha,\beta\in F$ be such that $0,1,\alpha,\beta$ are pairwise distinct. Let $A$ be a faithful commutative $F$-algebra, possibly nonassociative, admitting a countable generating set of Monster-type axes for these parameters.
    
    Must there exist a countable generating set $X$ of Monster-type axes of $A$ for the same parameters such that every $a\in X$ is $\perp_X$-anisotropic, where $\perp_X$ is the least orthogonality relation generated from $X$?

## Source or original work

    Louis Halle Rowen, The Axial Radical, 2026, first arXiv version. Section Five, Question Five point One, item Two, second sentence, printed page Thirteen.

## Definitions and assumptions

    Put $S=\{0,1,\alpha,\beta\}$. For $a\in A$, write $L_a(v)=av$ and $A_\lambda(a)=\{v\in A:L_a(v)=\lambda v\}$. A Monster-type axis is a nonzero idempotent $a$ with $\prod_{\lambda\in S}(L_a-\lambda\operatorname{id}_A)=0$ and the fusion rules
    $A_\mu(a)A_\nu(a)\subseteq\sum_{\lambda\in\mu\star\nu}A_\lambda(a)$ for all $\mu,\nu\in S$, using the table below. An empty table entry represents the zero subspace. Eigenspaces are allowed to vanish.
    
    $$
    \begin{array}{c|cccc}
    \star & 0 & 1 & \alpha & \beta\\ \hline
    0 & \{0\} & \varnothing & \{\alpha\} & \{\beta\}\\
    1 & \varnothing & \{1\} & \{\alpha\} & \{\beta\}\\
    \alpha & \{\alpha\} & \{\alpha\} & \{0,1\} & \{\beta\}\\
    \beta & \{\beta\} & \{\beta\} & \{\beta\} & \{0,1,\alpha\}
    \end{array}
    $$
    
    A generating set spans $A$ under linear combinations and multiplication. For such a set $X$, the relation $\perp_X$ is the intersection of all relations $R$ on $A$ with the following properties.
    
    - For every $a\in X$ and every distinct $\mu,\nu\in S$, one has $R(u,v)$ whenever $u\in A_\mu(a)$ and $v\in A_\nu(a)$.
    - The relation $R$ is symmetric.
    - For each $w\in A$, the relation is closed under finite linear combinations in its first argument with $w$ fixed in its second argument.
    - For all $u,y,v\in A$, $R(u,yv)$ implies $R(yu,v)$.
    
    An axis $a\in X$ is $\perp_X$-anisotropic if some $v\in A_1(a)$ satisfies $a\not\perp_X v$. This uses the full one-eigenspace, which is the line spanned by $a$ when the axis is primitive.

## Source attribution

Authors: Louis Halle Rowen

Location: Section Five, Question Five point One, item Two, second sentence, printed page Thirteen

Louis Halle Rowen posed the Monster-type subquestion and defined the least orthogonality relation used to state anisotropy.

Previous manuscript commit: `41237e8c03aaa8e97cbbfaf37e466c223d19d809`

## 中文题面

设 $F$ 为任意特征不等于二的域，取 $\alpha,\beta\in F$ 使 $0,1,\alpha,\beta$ 两两不同。设 $A$ 为忠实的交换 $F$-代数，乘法可以不满足结合律，并且 $A$ 有一个由这些参数下的 Monster 型轴组成的可数生成集。

是否必定存在由同一参数下的 Monster 型轴组成的可数生成集 $X$，使得每个 $a\in X$ 都是 $\perp_X$-各向异性的？这里 $\perp_X$ 是由 $X$ 生成的最小正交关系。
