import SphericalDesigns.Gram.Coefficients
import SphericalDesigns.Moments.Sizes
import SphericalDesigns.Enclosure.Rows

/-! Integer unweighted east and north columns. Their common scale
is 10¹⁰⁵. The factor 1/(m+1) is applied later. -/
namespace SphericalDesigns.Construction.Gram
open Finset Bessel Arc
set_option maxHeartbeats 1800000
set_option maxRecDepth 24000
set_option exponentiation.threshold 1024

abbrev Jets := ℕ → ℕ
def argNum (d : ℕ) := (Enclosure.W (limits d).center:ℤ)

def y (d : ℕ) (G : Jets) (e : Bool) (p i : ℕ) : ℤ :=
  if e then 10^9 * Enclosure.data (G p) i else
    (10^9*((p:ℤ)+1))*Enclosure.data (G p) i + argNum d * Enclosure.data (G (p+1)) i

structure Accurate (d : ℕ) (G : Jets) : Prop where
  small : d < 304
  start : G 0 = Enclosure.vector d
  tests : Enclosure.jetOK G

variable {d p i : ℕ} {G : Jets}

lemma num_bound (h : d < 304) : |argNum d| ≤ 2*10^12 := by
  have a : ∀ d : Fin 304, |argNum d.val| ≤ 2*10^12 := by decide +kernel
  exact a ⟨d,h⟩

lemma y_bound (hd : d < 304) (G : Jets) (e : Bool) (hp : p ≤ 14) (i : ℕ) :
    |y d G e p i| ≤ 5000*10^105 := by
  have q : |10^9*((p:ℤ)+1)| ≤ 15*10^9 := by rw [abs_le]; omega
  unfold y
  split
  · exact (Moments.times (by norm_num : |(10:ℤ)^9| ≤ 10^9)
      (Moments.data_bound ..)).trans (by norm_num)
  · exact (Moments.addb (Moments.times q (Moments.data_bound ..))
      (Moments.times (num_bound hd) (Moments.data_bound ..))).trans (by norm_num)

noncomputable section

lemma argNum_cast (d : ℕ) : (argNum d:ℝ) = 10^9*(B*(box d).t) := by
  have e := Enclosure.arg_eq (limits d).center
  change ((argNum d:ℝ)) = _
  unfold argNum
  push_cast
  rw [Enclosure.arg,Enclosure.D] at e
  push_cast at e
  simp only [box,tQ,Rat.cast_div,Rat.cast_pow,Rat.cast_ofNat,Rat.cast_natCast]
  linarith only [e]

lemma Accurate.values (a : Accurate d G) (hp : p ≤ 15) (hi : i ≤ 2160) :
    |Enclosure.fieldValue G i p-K i p (box d).t| ≤ 1/10^78 := by
  have h := Enclosure.jet_uniform (by have := a.small;omega : d < 320) a.start a.tests hp hi
  simpa only [Enclosure.location,if_pos a.small,Enclosure.arg,box,tQ,Rat.cast_div,
    Rat.cast_pow,Rat.cast_ofNat,Rat.cast_natCast] using h

def Y (d : ℕ) (e : Bool) (p i : ℕ) := basis 0 e i p (box d).t

lemma y_decode (d : ℕ) (G : Jets) (e : Bool) (p i : ℕ) :
    (y d G e p i:ℝ)/10^105 =
    if e then Enclosure.fieldValue G i p else
      ((p:ℝ)+1)*Enclosure.fieldValue G i p+B*(box d).t*Enclosure.fieldValue G i (p+1) := by
  cases e <;> simp only [y,Enclosure.fieldValue,Enclosure.value,Enclosure.scaleJ,
    Bool.false_eq_true,if_true,if_false] <;> push_cast
  · rw [argNum_cast];ring
  · ring

theorem Accurate.y_error (a : Accurate d G) (e : Bool) (hp : p ≤ 14) (hi : i ≤ 2160) :
    |(y d G e p i:ℝ)/10^105-Y d e p i| ≤ 1/10^74 := by
  have x := a.values (p:=p) (by omega) hi
  cases e
  · have q := a.values (p:=p+1) (by omega) hi
    have u : |B*(box d).t| ≤ 2000 := by
      have t := (Int.cast_le (R:=ℝ)).mpr (num_bound a.small)
      push_cast at t
      rw [argNum_cast,abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 10^9)] at t
      linarith only [t]
    have r : |(p:ℝ)+1| ≤ 15 := by
      rw [abs_of_nonneg (by positivity)]
      exact_mod_cast (by omega : p+1 ≤ 15)
    simp only [y_decode,Y,basis,Bool.false_eq_true,if_false,vertical,Nat.cast_zero,zero_add,div_one]
    rw [add_sub_add_comm,←mul_sub,←mul_sub]
    refine (abs_add_le ..).trans ?_
    rw [abs_mul,abs_mul]
    exact (add_le_add (mul_le_mul r x (abs_nonneg _) (by norm_num))
      (mul_le_mul u q (abs_nonneg _) (by norm_num))).trans (by norm_num)
  · simp only [y_decode,Y,basis,if_true]
    exact x.trans (by norm_num)

lemma Accurate.Y_bound (a : Accurate d G) (e : Bool) (hp : p ≤ 14) (hi : i ≤ 2160) :
    |Y d e p i| ≤ 5001 := by
  have u := (Int.cast_le (R:=ℝ)).mpr (y_bound a.small G e hp i)
  push_cast at u
  have v := a.y_error e hp hi
  rw [abs_le] at v u ⊢
  constructor <;> linarith only [v.1,v.2,u.1,u.2]

end
end SphericalDesigns.Construction.Gram
