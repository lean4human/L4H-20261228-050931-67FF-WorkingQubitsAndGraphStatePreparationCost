# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Can working qubits reduce the gate count for preparing a graph state?

## Original statement

    Is there a finite simple graph $G$ on $n$ vertices, an integer $s>0$ and an integer $t\ge 0$ such that its graph state can be prepared deterministically with at most $t$ controlled Z gates using $n+s$ initially zero qubits, but cannot be prepared within that budget using just $n$ initially zero qubits?

## Source or original work

    Yusei Yoshimura introduced the cost measure and the problem of minimizing it. Soh Kumabe, Ryuhei Mori and Yusei Yoshimura ask whether working qubits can strictly improve the minimum. Their graph description permits intermediate stabilizer states. Mehdi Mhalla and Simon Perdrix studied depth and ancillary resources earlier. James Davies and Andrew Jena discuss a related distance.

## Definitions and assumptions

    The graph is undirected. Its state is the unique normalized joint $+1$ eigenstate of the operators $X_v\prod_{w\in N(v)} Z_w$ for all vertices $v$, up to global phase. Single-qubit Clifford operations are free. A controlled Z gate can act on any pair. Computational-basis measurements are free, the measured qubit is discarded and later operations may depend on the results. The output must have exactly $n$ qubits. The gate bound holds on every possible branch. Equivalently one may count all two-qubit Clifford gates as in Definition 1.
