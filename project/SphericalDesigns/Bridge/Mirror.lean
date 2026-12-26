import SphericalDesigns.Bridge.Exterior

/-! Reflection on the full odd lattice, including all exterior residues. -/
namespace SphericalDesigns.Construction.Bridge
open Real Finset Counts Latitude Kernel SphericalDesigns.Mask.Tail SphericalDesigns.Wind
open Complex (I)
open scoped ComplexConjugate
noncomputable section
set_option maxHeartbeats 1300000
variable {n L : ℕ}

def mirror (n : ℕ) : Cycle n ≃ Cycle n where
  toFun a := (n:Cycle n)-1-a
  invFun a := (n:Cycle n)-1-a
  left_inv _ := sub_sub_cancel ..
  right_inv _ := sub_sub_cancel ..

lemma mirror_twice (n : ℕ) (a : Cycle n) : mirror n (mirror n a) = a := sub_sub_cancel ((n:Cycle n)-1) a

def flip (n : ℕ) : Whole n →ₗ[ℝ] Whole n where
  toFun v := fun b a => if b then -v b (mirror n a) else v b (mirror n a)
  map_add' _ _ := by ext b a;cases b <;> simp [add_comm]
  map_smul' _ _ := by ext b a;cases b <;> simp

lemma turn (n : ℕ) (a : Cycle n) :
    mirror n a = (((n:ℤ)-1-a.val : ℤ) : Cycle n) := by
  change (n:Cycle n)-1-a = _
  push_cast
  rw [ZMod.natCast_zmod_val]

lemma turn_angle (lp : 0 < (L:ℝ)) (j : ℤ) (k : ℤ) :
    (k/L:ℝ)*position L n ((n:ℤ)-1-j) = (k:ℝ)*π - k/L*position L n j := by
  unfold position mesh Tperiod
  push_cast
  field_simp
  ring

lemma wave_parity (k : ℤ) (x : ℝ) :
    wave ((k:ℝ)*π-x) = (((-1:ℝ)^k:ℝ):ℂ)*conj (wave x) := by
  unfold wave
  rw [←Complex.exp_conj,show I*(((k:ℝ)*π-x:ℝ):ℂ)=(k:ℂ)*((π:ℂ)*I)+ -(I*(x:ℂ)) by push_cast;ring,
    Complex.exp_add,Complex.exp_int_mul,Complex.exp_pi_mul_I]
  simp only [Complex.ofReal_zpow,Complex.ofReal_neg,Complex.ofReal_one,map_mul,
    Complex.conj_I,Complex.conj_ofReal,neg_mul]

lemma turn_read (lp : 0 < (L:ℝ)) (k : ℤ) (a : Cycle n) (x y : ℝ) :
    (read L n k (mirror n a) (-x) y).re = (-1:ℝ)^k * (read L n k a x y).re := by
  have e (u : ℝ) : evaluate u (-x) y = conj (evaluate u x y) := by
    rw [evaluate,evaluate,reflect_lin,linFrequency,reflected]
    push_cast
    ring
  have id : ψ L n (k/L) 0 * χ n k a = wave (k/L * position L n a.val) := by
    rw [position_eq lp,Int.cast_natCast,ZMod.natCast_zmod_val]
  rw [read,read,e,turn,←position_eq lp,turn_angle lp,wave_parity,id,
    mul_assoc,←map_mul,Complex.re_ofReal_mul,Complex.conj_re]

theorem full_flip (lp : 0 < (L:ℝ)) (k : ℤ) (v : Whole n) :
    full L n k (flip n v) = (-1:ℝ)^k * full L n k v := by
  change (∑ a, read L n k a (-(v true (mirror n a))) (v false (mirror n a))).re =
    (-1:ℝ)^k * (∑ a, read L n k a (v true a) (v false a)).re
  rw [Complex.re_sum,Complex.re_sum,mul_sum,←Equiv.sum_comp (mirror n)]
  apply sum_congr rfl
  intro a _
  rw [mirror_twice,turn_read lp]

end
end SphericalDesigns.Construction.Bridge
