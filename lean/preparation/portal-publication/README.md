# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Exact color counts for complete geometric graphs

## Original statement

    For every $n$, prove that $F(n)$ colors suffice for every general-position set of $n$ points and every sufficient palette has at least $F(n)$ colors.

## Source or original work

    TOPP credits the question to Ferran Hurtado. The integer-grid formula uses Basu and Roy's explicit radius bound for a polynomial zero set.

## Definitions and assumptions

    Write $E_n$ for the unordered pairs of distinct labels. For $n\le 2$ set $b=2$. Otherwise let $R=2^{2^{(n+10)^8}}$ and $b=1024(R+1)^2$. Enumerate all labeled configurations in $\{0,\ldots,b-1\}^2$. For a configuration $p$ and palette size $k$, let $T(p,k)$ be the sum over all maps $c:E_n\to\{0,\ldots,k-1\}$ of the product over ordered pairs of edges. A factor is zero when both edges have four distinct endpoints, the respective pairs of integer determinants have opposite signs, and the two colors agree. Every other factor is one. Let $B(p,k)$ be zero if $p$ has distinct sites with no three collinear and $T(p,k)=0$. Set $B(p,k)=1$ otherwise. Define $F(n)=\sum_{k=0}^{|E_n|-1}(1-\prod_p B(p,k))$, with the empty sum equal to zero.
