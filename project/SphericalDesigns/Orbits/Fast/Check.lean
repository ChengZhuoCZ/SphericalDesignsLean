import SphericalDesigns.Orbits.Fast.Numbers

/-! A second implementation of the finite checks. Each accepted block
provides a proof for exactly the same degrees and rows as Cfg.Checked. -/
namespace SphericalDesigns.Orbits.Fast
open Finset VerifiedDot
noncomputable section
set_option maxHeartbeats 1100000

variable (c : Cfg)

def gap (r k : ℕ) :=
  let D := den c.S c.b r k
  let l := Nat.mul (k+1) (Nat.add (sum (fun i => (value c r k i).lhs) c.n)
    (Nat.mul (polarTerm c.sym r) D))
  let m := Nat.add (Nat.mul (k+1) (sum (fun i => (value c r k i).rhs) c.n))
    (Nat.mul (c.target r k) D)
  dist l m

lemma dist_eq (m n : ℕ) : dist m n = ((m:ℤ)-n).natAbs := by
  change m-n+(n-m) = _
  omega

lemma gap_eq (r k : ℕ) : gap c r k = (c.residual r k).natAbs := by
  dsimp only [gap]
  rw [dist_eq]
  apply congrArg Int.natAbs
  simp only [Nat.mul_eq,Nat.add_eq,sum_eq,natSum_eq,Cfg.residual,intSum_eq,
    Int.natCast_mul,Int.natCast_add, Nat.cast_sum]
  have e : (∑ i : Fin c.n, ((value c r k i).lhs:ℤ)) -
      (∑ i : Fin c.n, ((value c r k i).rhs:ℤ)) =
      (∑ i : Fin c.n, (c.weights i:ℤ)*(c.X i).num c.S c.b r k) := by
    rw [← sum_sub_distrib]
    exact sum_congr rfl fun _ _ => (Mag.decompose _).trans (value_eq ..)
  rw [← e]
  ring

def test (r k i : ℕ) :=
  Nat.ble (Nat.mul (Nat.mul 4 c.T) (gap c r k)) (den c.S c.b r k) && c.checkQuad r k &&
  all (fun m => inside c.A (dz c r k m) && inside c.A (dv c r k m)) c.n &&
  all (linear c i (pack c.K (dz c r k) c.n) (pack c.K (dv c r k) c.n)) c.d

def block (a n : ℕ) :=
  all (fun j =>
    let idx := Nat.add a j
    let r := lookup c.rows idx ⟨0,0⟩
    test c r.r r.k idx) n

lemma rev_congr {R n : ℕ} {f g : ℕ → ℕ} (e : ∀ i < n, f i = g i) :
    revWord R f n = revWord R g n := by
  rw [rev_sum,rev_sum]
  exact sum_congr rfl fun _ h => congrArg (· * _) (e _ (mem_range.mp h))

variable {c}

lemma sound (p : c.Params) {r k i : ℕ} (h : test c r k i = true) :
    c.checkAt r k i = true := by
  simp only [test,Bool.and_eq_true,all_eq,checkAll_spec,gap_eq,Nat.ble_eq] at h
  obtain ⟨⟨⟨b,q⟩,s⟩,l⟩ := h
  have z (m) (hm : m < c.n) := z_eq p r k m (s m hm).1
  have v (m) (hm : m < c.n) := v_eq p r k m (s m hm).2
  have ez : pack c.K (dz c r k) c.n = c.rowZ r k := by
    rw [pack_eq]
    exact rev_congr (fun m hm => (z m hm).2)
  have ev : pack c.K (dv c r k) c.n = c.rowV r k := by
    rw [pack_eq]
    exact rev_congr (fun m hm => (v m hm).2)
  simp only [Cfg.checkAt,Cfg.checkBase,Cfg.checkSlope,Bool.and_eq_true,checkAll_spec,
    decide_eq_true_eq]
  simp only [ez,ev,linear_eq] at l
  exact ⟨⟨⟨b,q⟩,fun m hm => ⟨(z m hm).1,(v m hm).1⟩⟩,l⟩

structure Chunk (c : Cfg) (a n : ℕ) : Prop where
  proof : block c a n = true

lemma Chunk.checked {a n : ℕ} (h : Chunk c a n) (p : c.Params) : c.Checked a n := by
  have e := h.proof
  simp only [block,all_eq,checkAll_spec,lookup_eq,Nat.add_eq] at e
  constructor
  rw [Cfg.block,checkAll_spec]
  exact fun i hi => sound p (e i hi)

lemma combine {a n m : ℕ} (u : Chunk c a n) (v : Chunk c (a+n) m) : Chunk c a (n+m) := by
  have x := u.proof
  have y := v.proof
  constructor
  simp only [block,all_eq,checkAll_spec,Nat.add_eq] at x y ⊢
  intro i hi
  by_cases h : i < n
  · exact x i h
  · simpa only [Nat.add_assoc,Nat.add_sub_of_le (Nat.le_of_not_lt h)] using y (i-n) (by omega)

theorem finish (c : Cfg) (g : c.checkGeometry = true) (h : Chunk c 0 c.d) :
    HasSquareDesign c.t := by
  apply c.finish g
  simp only [Cfg.checkGeometry,Bool.and_eq_true] at g
  exact h.checked (c.params g.1.1)

end
end SphericalDesigns.Orbits.Fast
