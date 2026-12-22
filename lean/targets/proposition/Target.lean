import Mathlib.Data.Real.Basic
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Finset.Lattice.Union
import Mathlib.Logic.Relation

variable {α : Type} [PartialOrder α]

def LinExt (s : Finset α) : Type :=
  {g : s ≃ Fin s.card // ∀ i j : s, (i : α) < (j : α) → g i < g j}

noncomputable def numLE (s : Finset α) : ℕ := Nat.card (LinExt s)

def Endpoints (s : Finset α) (x y : α) : Prop :=
  x ∈ s ∧ y ∈ s ∧ x ≠ y ∧
  (∀ z ∈ s, ¬ z < x) ∧ (∀ z ∈ s, ¬ y < z)

def Incomp (x y : α) : Prop := ¬ x ≤ y ∧ ¬ y ≤ x

def Separate (s t : Finset α) : Prop :=
  Disjoint s t ∧ ∀ a ∈ s, ∀ b ∈ t, Incomp a b

variable [DecidableEq α]

def sQ (s : Finset α) (x y : α) : Finset α := (s.erase x).erase y

noncomputable def R (s : Finset α) (x y : α) : ℝ :=
  ((numLE s : ℝ) * numLE (sQ s x y)) /
    ((numLE (s.erase x) : ℝ) * numLE (s.erase y))

noncomputable def r (s : Finset α) (x y : α) : ℝ :=
  ((s.card : ℝ) - 1) / (s.card : ℝ) * R s x y

def wishpool_target_prop : Prop :=
  ∀ (α : Type) [DecidableEq α] [PartialOrder α]
    (s B : Finset α) (x y : α), Endpoints s x y → Separate s B →
    let M := (s ∪ B).card
    let n₀ := s.card
    numLE (s ∪ B) = Nat.choose M n₀ * numLE s * numLE B ∧
    R (s ∪ B) x y =
      R s x y * ((M : ℝ) * ((n₀ : ℝ) - 1)) / ((n₀ : ℝ) * ((M : ℝ) - 1)) ∧
    r (s ∪ B) x y = r s x y
