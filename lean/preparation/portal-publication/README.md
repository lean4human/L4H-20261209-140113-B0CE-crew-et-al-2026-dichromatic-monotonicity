# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Dichromatic Monotonicity Conjecture

## Original statement

    Let $D$ be a finite digraph with $n$ vertices. Its dichromatic polynomial $P_D$ is the unique real polynomial whose value $P_D(k)$, for each positive integer $k$, counts the maps from $V(D)$ to $\{1,\ldots,k\}$ with no monochromatic directed cycle. Prove that $F_D(x)=\frac{P_D(x)}{x^n}$ is nondecreasing on the real interval $[n-1,\infty)$.
    
    At $n=1$ and $x=0$, take the continuous extension $F_D(0)=P_D^\prime(0)$. For the empty digraph, $F_D$ is identically $1$.

## Source or original work

    Lila Crew, Benjamin Keller, Katharina Kuehr, Shao Yuan Lin, Megan Ixchel Monroy Rodríguez, and Tabitha Williams, Properties of the Dichromatic Polynomial, arXiv:2611.13273v1 (9 November 2026). Section 8.1, Conjecture 2 (Dichromatic Monotonicity Conjecture), printed p. 17.

## Definitions and assumptions

    A digraph has a finite vertex set and a set of ordered pairs as arcs. Two opposite arcs form a directed cycle of length two. The Lean model also allows loops and counts them as directed cycles of length one.
