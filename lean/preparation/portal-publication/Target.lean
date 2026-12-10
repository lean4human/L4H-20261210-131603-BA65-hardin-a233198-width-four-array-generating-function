import Mathlib

abbrev HardinA233198Target.Cell (n : ℕ) := Fin n × Fin 4

def HardinA233198Target.rank {n : ℕ} (v : HardinA233198Target.Cell n) : ℕ := 4 * v.1.val + v.2.val

def HardinA233198Target.Edge {n : ℕ} (v w : HardinA233198Target.Cell n) : Prop :=
  (v.1 = w.1 ∧ w.2.val = v.2.val + 1) ∨
  (w.1.val = v.1.val + 1 ∧ v.2 = w.2) ∨
  (w.1.val = v.1.val + 1 ∧ v.2.val = w.2.val + 1)

def HardinA233198Target.Bond (x y : Fin 8) : Prop := x ≠ y ∧ x.val + y.val ≠ 7

def HardinA233198Target.Earlier {V : Type*} (r : V → ℕ) (f : V → Fin 8) (v : V)
    (c : Fin 8) : Prop := ∃ w, r w < r v ∧ f w = c

def HardinA233198Target.Normal {V : Type*} (r : V → ℕ) (f : V → Fin 8) : Prop :=
  ∀ v,
    (2 ≤ (f v).val ∧ (f v).val ≤ 6 → HardinA233198Target.Earlier r f v 1) ∧
    (f v = 3 ∨ f v = 4 ∨ f v = 5 → HardinA233198Target.Earlier r f v 2) ∧
    (f v = 4 → HardinA233198Target.Earlier r f v 3)

def HardinA233198Target.Legal {n : ℕ} (f : HardinA233198Target.Cell n → Fin 8) : Prop :=
  (∃ h : 0 < n, f (⟨0, h⟩, 0) = 0) ∧ HardinA233198Target.Normal HardinA233198Target.rank f ∧
    ∀ v w, HardinA233198Target.Edge v w → HardinA233198Target.Bond (f v) (f w)

noncomputable def HardinA233198Target.a (n : ℕ) : ℕ := Nat.card {f : HardinA233198Target.Cell n → Fin 8 // HardinA233198Target.Legal f}

noncomputable def HardinA233198Target.A : PowerSeries ℚ :=
  PowerSeries.mk fun n => if n = 0 then 0 else (HardinA233198Target.a n : ℚ)

noncomputable def HardinA233198Target.numerator : PowerSeries ℚ :=
  PowerSeries.X * (11 - 1760 * PowerSeries.X + 99328 * PowerSeries.X ^ 2 -
    3080192 * PowerSeries.X ^ 3 + 55050240 * PowerSeries.X ^ 4 -
    369098752 * PowerSeries.X ^ 5)

noncomputable def HardinA233198Target.denominator : PowerSeries ℚ :=
  (1 - 16 * PowerSeries.X) *
    (1 - 192 * PowerSeries.X + 10240 * PowerSeries.X ^ 2 -
      278528 * PowerSeries.X ^ 3 + 4194304 * PowerSeries.X ^ 4)

def wishpool_target_prop : Prop :=
  HardinA233198Target.A = HardinA233198Target.numerator * HardinA233198Target.denominator⁻¹
