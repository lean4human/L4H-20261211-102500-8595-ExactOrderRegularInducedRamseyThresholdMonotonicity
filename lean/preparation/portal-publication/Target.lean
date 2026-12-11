import Mathlib

def wishpool_target_prop : Prop :=
  let exactThreshold (k : ℕ) : ℕ :=
    sInf {n : ℕ | 1 ≤ n ∧
      ∀ G : SimpleGraph (Fin n),
        ∃ S : Finset (Fin n), S.card = k ∧
          ∃ d : ℕ, ∀ v ∈ S,
            Nat.card {w : Fin n // w ∈ S ∧ G.Adj v w} = d}
  ∀ k : ℕ, 1 ≤ k → exactThreshold k ≤ exactThreshold (k + 1)
