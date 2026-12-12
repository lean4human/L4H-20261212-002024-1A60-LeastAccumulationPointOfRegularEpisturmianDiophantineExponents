# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Least accumulation point of the Diophantine exponent spectrum of regular episturmian words

## Original statement

    For each integer $d\ge 2$, let $X_d$ be the set of regular episturmian words of period $d$. For a word $t\in X_d$, let $(a_k)_{k\ge 1}$ denote its partial quotients. Put
    $$
    K(d)=\bigl\{\operatorname{dio}(t): t\in X_d
    \text{ and }\bigl(d=2\text{ or }\limsup_{k\to\infty}a_k\ge 3\bigr)\bigr\}.
    $$
    Determine the least accumulation point of $K(d)$ for every $d\ge 2$. Give the value $\lambda_d$ as a function of $d$ and prove that every neighborhood of $\lambda_d$ contains a point of $K(d)$ distinct from $\lambda_d$, and that $\lambda_d\le x$ for every accumulation point $x$ of $K(d)$.

## Source or original work

    Jarkko Peltomäki, Initial nonrepetitive complexity of regular episturmian words and their Diophantine exponents, European Journal of Combinatorics, volume 118, 2024, article 103942. Section Eight, Question Eight dot Six, second subquestion, preprint page forty-six.

## Definitions and assumptions

    Work over an alphabet of $d$ letters. A regular directive word of period $d$ has a decomposition $\Delta=x_1^{a_1}x_2^{a_2}\cdots$ into maximal runs, with each $a_k$ a positive integer. The run letters repeat the block $x_1\cdots x_d$ of pairwise distinct letters. For $\Delta=y_1y_2\cdots$, start with the empty word $u_1$ and let $u_{k+1}$ be the shortest palindrome with prefix $u_k y_k$. The standard word $c_\Delta$ is the limit of these nested prefixes. A word $t$ is episturmian with directive $\Delta$ if its set of finite contiguous factors equals that of $c_\Delta$.
    
    The Diophantine exponent $\operatorname{dio}(t)$ is the supremum of the thresholds $\rho$ for which $t$ has arbitrarily long prefixes $UV^e$ satisfying $|UV^e|/(|U|+|V|)\ge\rho$. Here $U$ is a finite word, $V$ is a nonempty finite word, and $V^e$ is a fractional power consisting of at least one copy of $V$ followed by a possibly empty proper prefix of $V$. The exponent may be infinite. Use neighborhoods in the order topology on $[0,+\infty]$.
