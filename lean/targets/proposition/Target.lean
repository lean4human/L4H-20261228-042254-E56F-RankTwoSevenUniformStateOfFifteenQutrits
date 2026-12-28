import Mathlib.Analysis.Matrix.PosDef
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Data.Fintype.Pi

open scoped ComplexOrder

abbrev TernaryLabel (n : ℕ) := Fin n → Fin 3
abbrev QutritOperator (n : ℕ) := Matrix (TernaryLabel n) (TernaryLabel n) ℂ
abbrev SplitFifteen := Fin 15 ≃ (Fin 7 ⊕ Fin 8)

def assembleTrits (s : SplitFifteen) (a : TernaryLabel 7) (b : TernaryLabel 8) :
    TernaryLabel 15 :=
  fun i => Sum.elim a b (s i)

noncomputable def sevenSiteTrace (ρ : QutritOperator 15) (s : SplitFifteen)
    (a c : TernaryLabel 7) : ℂ :=
  ∑ b : TernaryLabel 8, ρ (assembleTrits s a b) (assembleTrits s c b)

def wishpool_target_prop : Prop :=
  ∃ ρ : QutritOperator 15, ρ.PosSemidef ∧ ρ.trace = 1 ∧ ρ.rank = 2 ∧
    ∀ (s : SplitFifteen) (a c : TernaryLabel 7),
      sevenSiteTrace ρ s a c = if a = c then (1 : ℂ) / 2187 else 0
