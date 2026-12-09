import Mathlib

abbrev OnlineMetricExtension.Profile (n m : ℕ) :=
  Fin n → {rank : Fin m → Fin m // Function.Injective rank}

abbrev OnlineMetricExtension.Arrival (m : ℕ) := Fin m ≃ Fin m

/-- The ordered arrival prefix and each voter's pairwise comparisons on that prefix. -/
structure OnlineMetricExtension.Observation (n m : ℕ) where
  arrived : List (Fin m)
  prefers : Fin n → Fin m → Fin m → Bool

def OnlineMetricExtension.observe {n m : ℕ} (arrival : OnlineMetricExtension.Arrival m)
    (profile : OnlineMetricExtension.Profile n m) (round : ℕ) :
    OnlineMetricExtension.Observation n m where
  arrived := (List.ofFn arrival).take round
  prefers v a b := decide
    ((arrival.symm a).val < round ∧ (arrival.symm b).val < round ∧
      (profile v).val a < (profile v).val b)

/-- True replaces the incumbent. The rule receives the observations and its earlier decisions. -/
abbrev OnlineMetricExtension.Rule (n m : ℕ) :=
  List (OnlineMetricExtension.Observation n m) → List Bool → Bool

/-- After the first arrival, process the indicated number of further arrivals. -/
def OnlineMetricExtension.run {n m : ℕ} (rule : OnlineMetricExtension.Rule n m)
    (arrival : OnlineMetricExtension.Arrival m)
    (observation : ℕ → OnlineMetricExtension.Observation n m) :
    (later : ℕ) (inRange : later < m) : Fin m × List Bool :=
  Nat.rec (motive := fun i => i < m → Fin m × List Bool)
    (fun h => (arrival ⟨0, h⟩, []))
    (fun i previous h =>
      let state := previous (Nat.lt_trans (Nat.lt_succ_self i) h)
      let switch := rule ((List.range (i + 2)).map fun j => observation (j + 1)) state.2
      let winner := if switch then arrival ⟨i + 1, h⟩ else state.1
      (winner, state.2 ++ [switch]))
    later inRange

def OnlineMetricExtension.finalWinner {n m : ℕ} (hm : 0 < m)
    (rule : OnlineMetricExtension.Rule n m) (arrival : OnlineMetricExtension.Arrival m)
    (profile : OnlineMetricExtension.Profile n m) : Fin m :=
  (OnlineMetricExtension.run rule arrival (OnlineMetricExtension.observe arrival profile)
    (m - 1) (Nat.sub_lt hm (by decide : 0 < (1 : ℕ)))).1

/-- Full strict rankings refine the distances and consistently order any ties. -/
structure OnlineMetricExtension.Election (n m : ℕ) where
  Space : Type
  metric : MetricSpace Space
  location : Fin n ⊕ Fin m → Space
  arrival : OnlineMetricExtension.Arrival m
  profile : OnlineMetricExtension.Profile n m
  compatible : ∀ v a b,
    @dist Space metric.toDist (location (.inr a)) (location (.inl v)) <
      @dist Space metric.toDist (location (.inr b)) (location (.inl v)) →
    (profile v).val a < (profile v).val b

noncomputable def OnlineMetricExtension.socialCost {n m : ℕ}
    (election : OnlineMetricExtension.Election n m) (a : Fin m) : ℝ :=
  ∑ v : Fin n, @dist election.Space election.metric.toDist
    (election.location (.inr a)) (election.location (.inl v))

/-- The uniform square-root-of-thirteen guarantee asked for in §6, second question. -/
def wishpool_target_prop : Prop :=
  ∀ (m n : ℕ) (hm : 3 < m), 0 < n →
    ∃ rule : OnlineMetricExtension.Rule n m,
      ∀ (election : OnlineMetricExtension.Election n m) (a : Fin m),
        OnlineMetricExtension.socialCost election
          (OnlineMetricExtension.finalWinner (Nat.lt_trans (by decide : 0 < (3 : ℕ)) hm)
            rule election.arrival election.profile) ≤
          Real.sqrt 13 * OnlineMetricExtension.socialCost election a
