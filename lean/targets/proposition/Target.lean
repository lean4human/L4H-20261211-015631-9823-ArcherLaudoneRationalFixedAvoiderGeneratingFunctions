import Mathlib

def wishpool_target_prop : Prop :=
  let iterate {α : Type} (f : α → α) (steps : ℕ) (start : α) : α :=
    Nat.rec (motive := fun _ => α) start (fun _ previous => f previous) steps
  let theta : List ℕ → List ℕ := fun word =>
    let successor : ℕ → ℕ := fun value => word.getD (value - 1) 0
    (List.range word.length).flatMap fun index =>
      let root := index + 1
      let rest := ((List.range word.length).map fun step =>
        iterate successor (step + 1) root).takeWhile (fun value => value != root)
      if rest.all (fun value => decide (value < root)) then root :: rest else []
  let avoids : List ℕ → List ℕ → Bool := fun pattern word =>
    let positions := List.range word.length
    !(positions.any fun i =>
      positions.any fun j =>
        positions.any fun l =>
          let first := word.getD i 0
          let second := word.getD j 0
          let third := word.getD l 0
          decide (i < j ∧ j < l ∧
            ((pattern = [2, 3, 1] ∧ third < first ∧ first < second) ∨
              (pattern = [3, 1, 2] ∧ second < third ∧ third < first))))
  let series : List ℕ → ℕ → PowerSeries ℚ := fun pattern k =>
    PowerSeries.mk fun n =>
      (((List.range' 1 n).permutations'.filter fun word =>
        avoids pattern word && decide (iterate theta k word = word)).length : ℚ)
  ∀ pattern : List ℕ, (pattern = [2, 3, 1] ∨ pattern = [3, 1, 2]) →
    ∀ k : ℕ, 2 < k →
      ∃ numerator denominator : Polynomial ℚ,
        denominator.coeff 0 ≠ 0 ∧
          PowerSeries.mk (fun n => denominator.coeff n) * series pattern k =
            PowerSeries.mk (fun n => numerator.coeff n)
