import Mathlib.Analysis.Convex.Segment
import Mathlib.Basic.Real.Basic
import Mathlib.Data.Fintype.Powerset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

abbrev Pt75 := ℝ × ℝ
abbrev Edge75 (n : ℕ) := {ij : Fin n × Fin n // ij.1 < ij.2}

def turn75 (a b c : Pt75) : ℝ :=
  (b.1 - a.1) * (c.2 - a.2) - (b.2 - a.2) * (c.1 - a.1)

def general75 {n : ℕ} (p : Fin n → Pt75) : Prop :=
  Function.Injective p ∧ ∀ i j k, i ≠ j → i ≠ k → j ≠ k → turn75 (p i) (p j) (p k) ≠ 0

def inside75 {n : ℕ} (p : Fin n → Pt75) (e : Edge75 n) : Set Pt75 :=
  openSegment ℝ (p e.val.1) (p e.val.2)

def crosses75 {n : ℕ} (p : Fin n → Pt75) (e f : Edge75 n) : Prop :=
  e ≠ f ∧ (inside75 p e ∩ inside75 p f).Nonempty

def enough75 (n k : ℕ) : Prop :=
  ∀ p : Fin n → Pt75, general75 p →
    ∃ c : Edge75 n → Fin k, ∀ e f, crosses75 p e f → c e ≠ c f

def side75 (n : ℕ) : ℕ :=
  if n ≤ 2 then 2 else
    let r := 2 ^ (2 ^ ((n + 10) ^ 8))
    1024 * (r + 1) ^ 2

abbrev Cell75 (b : ℕ) := Fin b × Fin b

def gridTurn75 {b : ℕ} (a p q : Cell75 b) : ℤ :=
  ((p.1.val : ℤ) - a.1.val) * ((q.2.val : ℤ) - a.2.val) -
    ((p.2.val : ℤ) - a.2.val) * ((q.1.val : ℤ) - a.1.val)

def gridGeneral75 {n b : ℕ} (p : Fin n → Cell75 b) : Bool :=
  decide ((∀ i j, i ≠ j → p i ≠ p j) ∧
    ∀ i j k, i ≠ j → i ≠ k → j ≠ k → gridTurn75 (p i) (p j) (p k) ≠ 0)

def gridCross75 {n b : ℕ} (p : Fin n → Cell75 b) (e f : Edge75 n) : Bool :=
  let a := e.val.1
  let b := e.val.2
  let c := f.val.1
  let d := f.val.2
  decide (a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧
    gridTurn75 (p a) (p b) (p c) * gridTurn75 (p a) (p b) (p d) < 0 ∧
    gridTurn75 (p c) (p d) (p a) * gridTurn75 (p c) (p d) (p b) < 0)

def colorProduct75 {n b k : ℕ} (p : Fin n → Cell75 b) (c : Edge75 n → Fin k) : ℕ :=
  ∏ e : Edge75 n, ∏ f : Edge75 n, if gridCross75 p e f && (c e == c f) then 0 else 1

def colorTotal75 {n b : ℕ} (p : Fin n → Cell75 b) (k : ℕ) : ℕ :=
  ∑ c : Edge75 n → Fin k, colorProduct75 p c

def count75 (n : ℕ) : ℕ :=
  ∑ k ∈ Finset.range (Fintype.card (Edge75 n)),
    (1 - ∏ p : Fin n → Cell75 (side75 n),
      (if gridGeneral75 p && (colorTotal75 p k == 0) then 0 else 1))

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, enough75 n (count75 n) ∧ ∀ k : ℕ, enough75 n k → count75 n ≤ k
