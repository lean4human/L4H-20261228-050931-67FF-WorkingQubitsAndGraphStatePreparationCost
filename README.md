# Can working qubits reduce the gate count for preparing a graph state?

## Original statement

Is there a finite simple graph $G$ on $n$ vertices, an integer $s>0$ and an integer $t\ge 0$ such that its graph state can be prepared deterministically with at most $t$ controlled Z gates using $n+s$ initially zero qubits, but cannot be prepared within that budget using just $n$ initially zero qubits?

## Source or original work

Yusei Yoshimura introduced the cost measure and the problem of minimizing it. Soh Kumabe, Ryuhei Mori and Yusei Yoshimura ask whether working qubits can strictly improve the minimum. Their graph description permits intermediate stabilizer states. Mehdi Mhalla and Simon Perdrix studied depth and ancillary resources earlier. James Davies and Andrew Jena discuss a related distance.

## Definitions and assumptions

The graph is undirected. Its state is the unique normalized joint $+1$ eigenstate of the operators $X_v\prod_{w\in N(v)} Z_w$ for all vertices $v$, up to global phase. Single-qubit Clifford operations are free. A controlled Z gate can act on any pair. Computational-basis measurements are free, the measured qubit is discarded and later operations may depend on the results. The output must have exactly $n$ qubits. The gate bound holds on every possible branch. Equivalently one may count all two-qubit Clifford gates as in Definition 1.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Section 9. Working qubits and the cost of graph state preparation

https://quantum-journal.org/papers/q-2026-07-18-2165/pdf/

Paper 6b31d0a8d9872c83a3454c1b / 3 / workspace

SHA-256: e196849d006b6412deedbd3756264b2451fe9aa2fa5788a4026f39fca1192f52

Section 9, page 22, working qubit question in the last paragraph before Acknowledgments

All preparation algorithms developed in this paper avoid the use of working qubits. It remains unclear whether allowing working qubits can reduce the number of CZ operations.
