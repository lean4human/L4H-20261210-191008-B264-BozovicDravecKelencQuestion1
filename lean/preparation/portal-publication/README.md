# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Božović–Dravec–Kelenc Question 1 on externally supported independent sets in interval graphs

## Original statement

    Let \(G\) be a finite simple interval graph and let \(k\) be a positive integer. An externally supported independent set (ESI-set) is an independent set \(B\subseteq V(G)\) such that every vertex of \(N_G(B)\) has a neighbor in \(V(G)\setminus N_G[B]\). Can one decide in polynomial time, given \(G\) and \(k\), whether \(G\) has an ESI-set of size at least \(k\)?

## Source or original work

    Dragana Božović, Tanja Dravec, and Aleksander Kelenc, Externally supported independence in split and proper interval graphs, arXiv:2611.28073v1 (2026). §5, Question 1, printed p. 13.

## Definitions and assumptions

    Here \(N_G[B]\) is the union of \(B\) with all vertices adjacent to a vertex in \(B\), and \(N_G(B)=N_G[B]\setminus B\). An interval graph is the intersection graph of a family of nonempty closed real intervals, one per vertex. The Lean target encodes the graph by its adjacency matrix and the threshold in binary. It asks for one finite-alphabet deterministic Turing machine with a polynomial bound in the encoded input length. Correctness is required on every interval graph and positive threshold.
