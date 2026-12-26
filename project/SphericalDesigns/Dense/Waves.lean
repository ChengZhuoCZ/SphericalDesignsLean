import SphericalDesigns.Dense.Foot

/-! Packed trigonometric recurrences and their per-frequency residuals. -/
namespace SphericalDesigns.Dense
open VerifiedDot Finset
noncomputable section
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

def Beam.c (a : Beam) := (2*a.x*a.x)/U-U
def Beam.s (a : Beam) := (2*a.x*a.u)/U
def Beam.R (a : Beam) (d p : ℕ) := field d 111 (a.C p)
def Beam.I (a : Beam) (d p : ℕ) := field d 111 (a.S p)

variable {a : Beam} {d L q p i : ℕ}

lemma U_pos : 0 < U := by norm_num [U]

lemma Foot.u_pos (f : Foot L q a) : 0 < a.u := by have := f.u0;have := U_pos;omega

lemma Foot.steps (f : Foot L q a) :
    |a.c| ≤ 2^112 ∧ |a.s| ≤ 2^112 ∧
    |U*(a.c+U)-2*a.x*a.x| ≤ U ∧ |U*a.s-2*a.x*a.u| ≤ U := by
  have h {x : ℤ} (b : 0 < x) (c : x ≤ U) :
      0 ≤ (2*a.x*x)/U ∧ (2*a.x*x)/U ≤ 2*U ∧ |U*((2*a.x*x)/U)-2*a.x*x| ≤ U := by
    have z := Int.emod_nonneg (2*a.x*x) U_pos.ne'
    have t := Int.emod_lt_of_pos (2*a.x*x) U_pos
    have j := Int.emod_add_mul_ediv (2*a.x*x) U
    have y := mul_le_mul (mul_le_mul_of_nonneg_left f.x1.le (show (0:ℤ) ≤ 2 by decide)) c
      b.le (by have := U_pos;positivity)
    refine ⟨Int.ediv_nonneg (by have := f.x0;positivity) U_pos.le,?_,by rw [abs_le];omega⟩
    apply le_of_mul_le_mul_left _ U_pos
    linarith only [j,z,y]
  obtain ⟨c,e,k⟩ := h f.x0 f.x1.le
  obtain ⟨s,t,m⟩ := h f.u_pos f.u1
  unfold Beam.c Beam.s
  rw [sub_add_cancel]
  refine ⟨?_,?_,k,m⟩ <;> rw [abs_le] <;> unfold U at * <;> omega

structure Wave (d p : ℕ) (a : Beam) : Prop where
  r : Code d 111 (a.C p)
  i : Code d 111 (a.S p)
  r0 : a.R d p 0 = if p = 0 then U else a.x
  i0 : a.I d p 0 = if p = 0 then 0 else a.u
  re : ∀ j, j+1 < d →
    |U*a.R d p (j+1)-(a.c*a.R d p j-a.s*a.I d p j)| ≤ 2^115
  im : ∀ j, j+1 < d →
    |U*a.I d p (j+1)-(a.s*a.R d p j+a.c*a.I d p j)| ≤ 2^115

lemma zmul_le {x y X Y : ℤ} (p : |x| ≤ X) (q : |y| ≤ Y) : |x*y| ≤ X*Y := by
  rw [abs_mul]; exact mul_le_mul p q (abs_nonneg _) ((abs_nonneg _).trans p)

lemma zadd_le {x y X Y : ℤ} (p : |x| ≤ X) (q : |y| ≤ Y) : |x+y| ≤ X+Y :=
  (abs_add_le ..).trans (add_le_add p q)

lemma zsub_le {x y X Y : ℤ} (p : |x| ≤ X) (q : |y| ≤ Y) : |x-y| ≤ X+Y :=
  (abs_sub ..).trans (add_le_add p q)

theorem wave (k : 0 < d) (f : Foot L q a) (b : beamOk d p a = true) : Wave d p a := by
  simp only [beamOk,Bool.and_eq_true,decide_eq_true_eq] at b
  obtain ⟨⟨⟨⟨r,i⟩,t⟩,v⟩,w⟩ := b
  change Code d 111 (a.C p) at r
  change Code d 111 (a.S p) at i
  rw [r.first (by decide) k,i.first (by decide) k] at t
  simp only [r.head (by decide),r.tail (by decide) k,i.head (by decide),i.tail (by decide) k,
    zsmul,zsub,zadd] at v w
  obtain ⟨c,s,_⟩ := f.steps
  have x (j : ℕ) : |a.R d p j| ≤ 2^111 := field_bound ..
  have y (j : ℕ) : |a.I d p j| ≤ 2^111 := field_bound ..
  have z : |U| ≤ 2^110 := by norm_num [U]
  refine ⟨r,i,t.1,t.2,?_,?_⟩
  · intro j hj
    exact Code.bound (by decide : 115 < 256) (fun n _ => (add_le_add
      (zsub_le (zmul_le z (x (n+1))) (zsub_le (zmul_le c (x n)) (zmul_le s (y n)))) le_rfl).trans_lt
        (by norm_num)) v (by omega : j < d-1)
  · intro j hj
    exact Code.bound (by decide : 115 < 256) (fun n _ => (add_le_add
      (zsub_le (zmul_le z (y (n+1))) (zadd_le (zmul_le s (x n)) (zmul_le c (y n)))) le_rfl).trans_lt
        (by norm_num)) w (by omega : j < d-1)

end
end SphericalDesigns.Dense
