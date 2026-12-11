import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj],
    let availableAfter (available : Finset V) (chosen : V) : Finset V :=
      available.filter (fun vertex => ¬ (chosen = vertex ∨ G.Adj chosen vertex))
    let sequentialCdf : Nat → Finset V → ℚ :=
      Nat.rec (motive := fun _ => Finset V → ℚ)
        (fun available => if available = ∅ then 1 else 0)
        (fun _ previous available =>
          if available = ∅ then 1
          else (available.sum fun chosen => previous (availableAfter available chosen)) /
            (available.card : ℚ))
    let jammed : Finset (Finset V) := by
      classical
      exact (Finset.univ : Finset V).powerset.filter
        (fun occupied => Maximal G.IsIndepSet (occupied : Set V))
    let staticCdf (k : Nat) : ℚ :=
      ((jammed.filter fun occupied => occupied.card ≤ k).card : ℚ) / (jammed.card : ℚ)
    (∀ k : Nat, sequentialCdf k Finset.univ ≤ staticCdf k) ∨
      (∀ k : Nat, staticCdf k ≤ sequentialCdf k Finset.univ)
