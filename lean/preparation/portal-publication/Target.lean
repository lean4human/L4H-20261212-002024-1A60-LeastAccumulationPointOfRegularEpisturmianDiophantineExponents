import Mathlib

def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 2 ≤ d →
  let isPrefix (initial whole : List (Fin d)) : Prop :=
    ∃ tail : List (Fin d), whole = initial ++ tail
  let occurs (word : ℕ → Fin d) (block : List (Fin d)) : Prop :=
    ∃ start : ℕ, ∀ i : Fin block.length, word (start + i.val) = block.get i
  let isStandard (directive standard : ℕ → Fin d) : Prop :=
    ∃ central : ℕ → List (Fin d),
      central 0 = [] ∧
      (∀ k : ℕ,
        let initial := central k ++ [directive k]
        isPrefix initial (central (k + 1)) ∧
          (central (k + 1)).reverse = central (k + 1) ∧
          (∀ other : List (Fin d), isPrefix initial other → other.reverse = other →
            (central (k + 1)).length ≤ other.length)) ∧
      (∀ (k : ℕ) (i : Fin (central k).length), standard i.val = (central k).get i)
  let isRegular (directive : ℕ → Fin d) (a : ℕ → ℕ) : Prop :=
    ∃ (letter : ℕ → Fin d) (start : ℕ → ℕ),
      (∀ k : ℕ, letter (k + d) = letter k) ∧
      (∀ i j : ℕ, i < d → j < d → letter i = letter j → i = j) ∧
      start 0 = 0 ∧
      (∀ k : ℕ, 0 < a k ∧ start (k + 1) = start k + a k) ∧
      (∀ k i : ℕ, i < a k → directive (start k + i) = letter k)
  let dio (word : ℕ → Fin d) : ENNReal :=
    sSup {ρ : ENNReal | ∀ N : ℕ, ∃ initialLength period powerLength : ℕ,
      0 < period ∧ period ≤ powerLength ∧ N ≤ initialLength + powerLength ∧
      (∀ i : ℕ, i + period < powerLength →
        word (initialLength + i) = word (initialLength + i + period)) ∧
      ρ ≤ ((initialLength + powerLength : ℕ) : ENNReal) /
        ((initialLength + period : ℕ) : ENNReal)}
  let spectrum : Set ENNReal :=
    {value | ∃ (a : ℕ → ℕ) (directive standard word : ℕ → Fin d),
      isRegular directive a ∧ isStandard directive standard ∧
      (∀ block : List (Fin d), occurs word block ↔ occurs standard block) ∧
      (d = 2 ∨ ∀ N : ℕ, ∃ k : ℕ, N ≤ k ∧ 3 ≤ a k) ∧
      value = dio word}
  let accumulationPoints : Set ENNReal :=
    {point | ∀ neighborhood : Set ENNReal, neighborhood ∈ nhds point →
      ∃ other : ENNReal, other ∈ spectrum ∧ other ∈ neighborhood ∧ other ≠ point}
  ∃ least : ENNReal, IsLeast accumulationPoints least
