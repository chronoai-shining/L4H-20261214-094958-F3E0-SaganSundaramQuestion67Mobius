import Mathlib

open scoped BigOperators

/-- Add the two endpoint sets to the proper cumulative prefixes. -/
def saganSundaram67Endpoints {n : ℕ} (cuts : Finset (Finset (Fin n))) :
    Finset (Finset (Fin n)) :=
  insert ∅ (insert Finset.univ cuts)

/-- A block is the difference between two successive prefixes. -/
noncomputable def saganSundaram67Gaps {n : ℕ} (cuts : Finset (Finset (Fin n))) :
    Finset (Finset (Fin n) × Finset (Fin n)) := by
  classical
  let endpoints := saganSundaram67Endpoints cuts
  exact (endpoints.product endpoints).filter fun (a, b) =>
    a ⊂ b ∧ ¬ ∃ c ∈ endpoints, a ⊂ c ∧ c ⊂ b

def saganSundaram67Valid (d r n : ℕ) (cuts : Finset (Finset (Fin n))) : Prop :=
  0 < n ∧
    (∀ a ∈ cuts, a.Nonempty ∧ a ≠ Finset.univ) ∧
    (∀ a ∈ cuts, ∀ b ∈ cuts, a ⊆ b ∨ b ⊆ a) ∧
    (∀ p ∈ saganSundaram67Gaps cuts, (p.2.card - p.1.card) % d = r)

/-- A coarsening forgets cuts. The new bottom is supplied by `WithBot`. -/
abbrev SaganSundaram67Poset (d r n : ℕ) :=
  WithBot {cuts : OrderDual (Finset (Finset (Fin n))) // saganSundaram67Valid d r n cuts}

/-- Enumerate valid cut families together with the adjoined bottom. -/
noncomputable instance saganSundaram67PosetFintype (d r n : ℕ) :
    Fintype (SaganSundaram67Poset d r n) := by
  letI : DecidablePred (saganSundaram67Valid d r n) := Classical.decPred _
  change Fintype (Option {cuts : Finset (Finset (Fin n)) //
    saganSundaram67Valid d r n cuts})
  infer_instance

/-- The signed Fuss–Catalan factor with arity q and index m. -/
def saganSundaram67Factor (q m : ℕ) : ℤ :=
  (-1 : ℤ) ^ m * Int.ofNat ((q * m).choose m / ((q - 1) * m + 1))

/-- For an admissible size s, sum the signed factors over the ordered
partitions of a block of size s, using multinomial multiplicities. -/
noncomputable def saganSundaram67BlockSum (d r q s : ℕ) : ℤ := by
  classical
  exact ∑ k ∈ Finset.Icc 1 s,
    saganSundaram67Factor q ((k - 1) / q) *
      (∑ sizes : Fin k → Fin (s + 1),
        if (∀ i, 0 < (sizes i).val ∧ (sizes i).val % d = r) ∧
            (∑ i, (sizes i).val) = s then
          Int.ofNat (s.factorial / ∏ i, ((sizes i).val).factorial)
        else 0)

/-- The proposed value at every pair, extended by zero off the order relation. -/
noncomputable def saganSundaram67Formula {d r n : ℕ}
    (x y : SaganSundaram67Poset d r n) : ℤ := by
  classical
  let q := d / Nat.gcd d r
  exact if x ≤ y then
    match x, y with
    | none, none => 1
    | some _, none => 0
    | none, some b =>
        -(∏ p ∈ saganSundaram67Gaps b.val,
          saganSundaram67BlockSum d r q (p.2.card - p.1.card))
    | some a, some b =>
        ∏ p ∈ saganSundaram67Gaps b.val,
          saganSundaram67Factor q
            (((a.val : Finset (Finset (Fin n))).filter
              (fun c => p.1 ⊂ c ∧ c ⊂ p.2)).card / q)
  else 0

/-- The explicit formula is the inverse of the zeta function. Since the
formula vanishes off the order relation, the interval sum suffices. -/
noncomputable def wishpool_target_prop : Prop := by
  classical
  exact ∀ (d r n : ℕ), 1 < r → r < d →
    ∀ x z : SaganSundaram67Poset d r n, x ≤ z →
      (∑ y ∈ (Finset.univ.filter fun y => x ≤ y ∧ y ≤ z),
        saganSundaram67Formula y z) = (if x = z then 1 else 0)
