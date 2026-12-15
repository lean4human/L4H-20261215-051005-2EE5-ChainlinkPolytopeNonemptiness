# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    When is a chainlink polytope nonempty?

## Original statement

    Immediately after Lemma 6.1, Ezgi Kantarcı Oğuz, Cem Yalım Özel, and Mohan Ravichandran write, “Determining exactly when these polytopes are non-empty is a tricky problem and does not seem to have a nice solution.” Determine exactly when the full chainlink polytope $\mathrm{CL}(a,\ell)$ of Definition 3.1 is nonempty. The authors observe that the link parameter must be at most the arithmetic mean of the parts.
    
    The pinned Trureturing theorem `ChainlinkCriterion.nonempty_iff` supplies the complete answer. The full polytope is nonempty if and only if both of the following bounds hold.
    $$
    s\ell \le \sum_{i=0}^{s-1} a_i,
    \qquad
    k\ell \le \sum_{r=0}^{k} a_{i-r}
    \quad\text{for every } i\in\mathbb Z/s\mathbb Z \text{ and integer } 0\le k<s.
    $$
    The first bound is for the entire cycle. The second uses the block of $k+1$ consecutive parts ending at $i$. The frozen Lean target states this equivalence for verification by Lean4Human.

## Source or original work

    Ezgi Kantarcı Oğuz, Cem Yalım Özel, and Mohan Ravichandran, Chainlink Polytopes and Ehrhart-Equivalence, arXiv:2211.08382v1, 15 November 2022. Page 16, the paragraph immediately after Lemma 6.1.

## Definitions and assumptions

    Let $s\ge 1$ be an integer, let $a=(a_0,\ldots,a_{s-1})$ be a composition with positive integer parts, and let $\ell\ge 0$ be real. Indices are taken modulo $s$. The total of the composition is $\sum_{i=0}^{s-1}a_i$. The full polytope consists of all $x\in\mathbb R^s$ satisfying
    $$
    0\le x_i\le a_i,\qquad x_i-x_{i+1}\le a_i-\ell
    \quad\text{for every } i\in\mathbb Z/s\mathbb Z.
    $$
    
    The introduction describes the link parameter as a nonnegative integer. Definition 3.1 requires nonnegativity, and Lemma 6.1 takes the parameter to be real. Here the parameter is a nonnegative real number, and the coordinates are numbered from zero.
