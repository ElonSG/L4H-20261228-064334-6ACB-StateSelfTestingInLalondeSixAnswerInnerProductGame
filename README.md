# State self-testing in Lalonde’s six-answer inner product game

## Original statement

Every finite-dimensional bipartite entangled pure state $|\psi\rangle$ that permits perfect play in Lalonde’s inner product game $\mathfrak G_{4,3,6,6}$ admits local isometries extracting the state
$$|\Phi\rangle=\frac{|00\rangle+|11\rangle+2|22\rangle+2|33\rangle+2|44\rangle+2|55\rangle}{\sqrt{18}}.$$
Precisely, there must exist positive integers $r,s$, isometries $U:\mathbb C^m\to\mathbb C^6\otimes\mathbb C^r$ and $V:\mathbb C^n\to\mathbb C^6\otimes\mathbb C^s$, and a unit vector $|\eta\rangle\in\mathbb C^r\otimes\mathbb C^s$ such that $(U\otimes V)|\psi\rangle=|\Phi\rangle\otimes|\eta\rangle$ after grouping the two six-dimensional registers together.

## Source or original work

Olivier Lalonde asks whether perfect play forces the state in his construction. His certificate excludes maximally entangled strategies. Ranyiliu Chen establishes self-testing for a game obtained by reducing each answer alphabet.

## Definitions and assumptions

Let $m,n$ be positive integers. The shared vector in $\mathbb C^m\otimes\mathbb C^n$ has norm one and is not a product. Inputs $x=0,1,2,3$ and $y=0,1,2$ are uniform and independent. Each player returns one of $0,\ldots,5$. The pair $(a,b)$ loses exactly when
$$\sum_{i=0}^5 X_x(i,a)w_iY_y(i,b)=0,\qquad w=(1,1,2,2,2,2).$$
Each line below lists the six rows of one real matrix in order. Each character is one entry, with + and - denoting one and minus one. Answers select columns. These are the columns in Appendix A scaled individually to remove denominators.

    X0  0000++  0000-+  000+00  00+000  0+0000  +00000
    X1  ++0000  -+0000  00++++  00--++  00-+-+  00+--+
    X2  00++++  00--++  ++00-+  --00-+  -+-+00  -++-00
    X3  00++++  00--++  ++-+00  +++-00  -+00-+  +-00-+
    Y0  0000++  0000-+  00++00  00-+00  ++0000  -+0000
    Y1  00++++  00--++  00-+-+  ++0000  -+0000  00+--+
    Y2  00++++  00--++  0+-+00  +000-+  0++-00  +000+-

Perfect play means there exist positive semidefinite effects $A_{x,a}$ on Alice’s space and $B_{y,b}$ on Bob’s space, summing to the respective identities over answers for each input, with $\langle\psi|A_{x,a}\otimes B_{y,b}|\psi\rangle=0$ for every losing pair on every input. No communication is allowed.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Section 4.1. State self-testing in the six-answer game

https://arxiv.org/pdf/2608.05378v1

Paper 6b319ce5d9872c83a3454708 / 3 / selftest

SHA-256: 94bd810647c4c0331da9aefdd74cb23aeaddb67d344bb020cb858a57b12e06da

Section 4.1, page 4, last paragraph, second sentence

Much more strongly, numerical simulations suggest that the game is a self-test for the state (2), i.e. any entangled state $|\Phi'\rangle$ which enables a perfect entangled strategy for the game is such that $|\Phi\rangle$ can be extracted out of $|\Phi'\rangle$ using local operations.
