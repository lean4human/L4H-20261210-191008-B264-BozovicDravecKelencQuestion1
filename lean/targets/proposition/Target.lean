import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.Finset.Card
import Mathlib.Data.Nat.Bits
import Mathlib.Data.Real.Basic

/-- An adjacency-matrix instance of the ESI Set decision problem. -/
structure BozovicESIInstance where
  order : ℕ
  graph : SimpleGraph (Fin order)
  decidableAdj : DecidableRel graph.Adj
  threshold : ℕ

/-- The unary vertex count and a zero delimiter precede the row-major adjacency matrix
and the little-endian binary threshold. -/
def BozovicESIInstance.encode (input : BozovicESIInstance) : List Bool :=
  List.replicate input.order true ++ [false] ++
    (List.ofFn fun u : Fin input.order => List.ofFn fun v : Fin input.order =>
      @decide (input.graph.Adj u v) (input.decidableAdj u v)).flatten ++ input.threshold.bits

/-- The graph admits a representation by nonempty closed real intervals. -/
def BozovicESIInstance.isIntervalGraph (input : BozovicESIInstance) : Prop :=
  ∃ left right : Fin input.order → ℝ,
    (∀ v, left v ≤ right v) ∧
    ∀ u v, input.graph.Adj u v ↔ u ≠ v ∧ left u ≤ right v ∧ left v ≤ right u

/-- An independent set whose open neighborhood is dominated from outside its closed
neighborhood. -/
def BozovicESIInstance.isESI (input : BozovicESIInstance)
    (selected : Finset (Fin input.order)) : Prop :=
  (∀ u ∈ selected, ∀ v ∈ selected, ¬ input.graph.Adj u v) ∧
    ∀ v, v ∉ selected → (∃ u ∈ selected, input.graph.Adj v u) →
      ∃ w, input.graph.Adj v w ∧ w ∉ selected ∧
        ∀ u ∈ selected, ¬ input.graph.Adj w u

/-- Božović–Dravec–Kelenc Question 1, with graph input and polynomial bit time. -/
def wishpool_target_prop : Prop :=
  ∃ answer : BozovicESIInstance → Bool,
    (∃ machine : Turing.TM2ComputableInPolyTime BozovicESIInstance.encode (fun b => [b]) answer,
      ∀ k : machine.tm.K, Finite (machine.tm.Γ k)) ∧
    ∀ input, input.isIntervalGraph → 0 < input.threshold →
      (answer input = true ↔ ∃ selected, input.isESI selected ∧ input.threshold ≤ selected.card)
