# Can a rank two state of fifteen qutrits have every seven-party reduction maximally mixed?

## Original statement

Does there exist a density operator $\rho$ of rank exactly two on $(\mathbb C^3)^{\otimes 15}$ such that for every seven-element set $S$ of sites, $\operatorname{Tr}_{S^c}(\rho)=I_{2187}/2187$?

## Source or original work

Palash Pandya asks whether the rank bound from his exclusion of pure states is attainable. His earlier work constructs a state of rank nine with the required reductions. Xiao Zhang, Shanqi Pang, Shao-Ming Fei and Zhu-Jun Zheng study related mixed states and tabulate smaller qutrit systems.

## Definitions and assumptions

The fifteen qutrits are labeled. A density operator is positive semidefinite and has trace one. The partial trace sums over a common basis label on the eight omitted sites. The identity acts on the $3^7=2187$ dimensional space of the retained sites. The two positive eigenvalues may differ.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Section 5. Attainability of the rank bound for fifteen qutrits

https://arxiv.org/pdf/2612.37243v1

Paper 6b31d92a05bc58848664e3c6 / 3 / rank

SHA-256: 08a0eb465dbb3e0210c4ec51309c5d0ddb2fcda224096feb6740dc93ae71131c

Section 5, page 6, second sentence of the paragraph beginning For fifteen qutrits

For fifteen qutrits, Theorem 1 gives a lower bound of two on the rank of a state with the prescribed marginals. We do not know whether rank two is attainable.
