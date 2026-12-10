import Mathlib

def HardinA233171.prior {n : ℕ} (f : Fin n → Fin 5 → Fin 6)
    (i : Fin n) (j : Fin 5) (d : Fin 6) : Prop :=
  ∃ r k, (r < i ∨ r = i ∧ k < j) ∧ f r k = d

def HardinA233171.normal {n : ℕ} (s : Bool × Bool)
    (f : Fin n → Fin 5 → Fin 6) : Prop :=
  ∀ i j, ((f i j = 2 ∨ f i j = 3 ∨ f i j = 4) →
      s.1 = true ∨ HardinA233171.prior f i j 1) ∧
    (f i j = 3 → s.2 = true ∨ HardinA233171.prior f i j 2)

def HardinA233171.rowLegal (c : Fin 5 → Fin 6) : Prop :=
  ∀ j : Fin 4, c j.castSucc ≠ c j.succ ∧
    (c j.castSucc).val + (c j.succ).val ≠ 5

def HardinA233171.bonds (c d : Fin 5 → Fin 6) : Prop :=
  ∀ j : Fin 4,
    (c j.castSucc ≠ d j.succ ∧ (c j.castSucc).val + (d j.succ).val ≠ 5) ∧
    (c j.succ ≠ d j.castSucc ∧ (c j.succ).val + (d j.castSucc).val ≠ 5)

def HardinA233171.legal {n : ℕ} (A : Fin n × Fin 5 → Fin 6) : Prop :=
  (∃ i : Fin n, i.val = 0 ∧ A (i, 0) = 0) ∧
    (∀ i, HardinA233171.rowLegal (fun j => A (i, j))) ∧
    (∀ (i : Fin n) (h : i.val + 1 < n),
      HardinA233171.bonds (fun j => A (i, j))
        (fun j => A (⟨i.val + 1, h⟩, j))) ∧
    HardinA233171.normal (false, false) (fun i j => A (i, j))

noncomputable def HardinA233171.count (n : ℕ) : ℕ := by
  classical
  exact (Finset.univ.filter (fun A : Fin n × Fin 5 → Fin 6 =>
    HardinA233171.legal A)).card

def wishpool_target_prop : Prop :=
  ∀ n : ℕ,
    (HardinA233171.count (n + 8) : ℤ) =
      480 * HardinA233171.count (n + 7) -
      60416 * HardinA233171.count (n + 6) +
      1966080 * HardinA233171.count (n + 5) +
      22020096 * HardinA233171.count (n + 4) -
      1845493760 * HardinA233171.count (n + 3) +
      22548578304 * HardinA233171.count (n + 2) -
      68719476736 * HardinA233171.count (n + 1)
