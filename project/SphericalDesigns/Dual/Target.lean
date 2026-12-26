import SphericalDesigns.Dual.Shift
import SphericalDesigns.Enclosure.Jets
import SphericalDesigns.Triangle.Check
import SphericalDesigns.TransitionBudget

/-! The six leading physical orders. Use the normalized derivatives
of B x G, so the application to q f has scale β/B ≤ 1. In the
constant term the two nominal evaluations are subtracted before
any norm estimates are taken. -/
namespace SphericalDesigns.Construction.Dual
open Finset Moments SphericalDesigns.VerifiedDot Enclosure Bessel
set_option maxHeartbeats 2000000
set_option maxRecDepth 24576
set_option exponentiation.threshold 1800

def slot (d : Fin 6) : ℕ := ![12,14,23,33,41,49] d
def sizeN (d : Fin 6) := Triangle.span 1 (slot d)

def address (d : Fin 6) (e : Bool) := 308+2*d.val + if e then 1 else 0
def coord (d : Fin 6) (e : Bool) := location (address d e)
noncomputable section
def num (d : Fin 6) (e : Bool) (p i : ℕ) :=
  let G := Enclosure.jet (address d e)
  (W (coord d e):ℤ) * data (G p) i + (10^9*(p:ℤ)) * data (G (p-1)) i

def raw (d : Fin 6) (e : Bool) (p i : ℕ) :=
  if p = 0 then num d false 0 i - (if d.val = 0 then 0 else num d true 0 i)
  else num d e p i

def numVec (d : Fin 6) (e : Bool) (p : ℕ) :=
  let G := Enclosure.jet (address d e)
  let n := sizeN d
  (W (coord d e):ℤ) * slice n (G p) (slot d) +
    (10^9*(p:ℤ)) * slice n (G (p-1)) (slot d)

def rawVec (d : Fin 6) (e : Bool) (p : ℕ) :=
  if p = 0 then numVec d false 0 - (if d.val = 0 then 0 else numVec d true 0)
  else numVec d e p

variable {d : Fin 6} {i p : ℕ}

lemma small_slot (d : Fin 6) : 12 ≤ slot d ∧ slot d ≤ 49 ∧ Low.index (slot d + 1) = 1 := by
  fin_cases d <;> decide +kernel

lemma sizeN_le (d : Fin 6) : sizeN d ≤ 940 := by fin_cases d <;> decide +kernel

lemma address_lt (d : Fin 6) (e : Bool) : address d e < 320 := by
  unfold address;split <;> omega

lemma coord_bounds (d : Fin 6) (e : Bool) : coord d e ≤ 35*10^6 := by
  fin_cases d <;> cases e <;> decide +kernel

lemma num_eq (d : Fin 6) (e : Bool) (p : ℕ) :
    numVec d e p = zword 768 (sizeN d) (fun i => num d e p (col (slot d) i)) := by
  dsimp only [numVec]
  rw [slice_eq,slice_eq,zsmul,zsmul,zadd];rfl

lemma raw_eq (d : Fin 6) (e : Bool) (p : ℕ) :
    rawVec d e p = zword 768 (sizeN d) (fun i => raw d e p (col (slot d) i)) := by
  by_cases h : p = 0
  · by_cases a : d.val = 0
    · simp only [rawVec,raw,if_pos h,if_pos a,sub_zero,num_eq]
    · simp only [rawVec,raw,if_pos h,if_neg a,num_eq,zsub]
  · simp only [rawVec,raw,if_neg h,num_eq]

lemma num_bound (d : Fin 6) (e : Bool) (hp : p ≤ 9) (i : ℕ) :
    |num d e p i| ≤ 2^360 := by
  have a : |(W (coord d e):ℤ)| ≤ 36*10^9 := by
    have := coord_bounds d e
    unfold W;rw [abs_le];omega
  have b : |10^9*(p:ℤ)| ≤ 9*10^9 := by rw [abs_le];omega
  exact (addb (times a (data_bound ..)) (times b (data_bound ..))).trans (by norm_num)

lemma raw_bound (d : Fin 6) (e : Bool) (hp : p ≤ 9) (i : ℕ) :
    |raw d e p i| ≤ 2^361 := by
  rw [raw]
  split
  · have h : |if d.val = 0 then (0:ℤ) else num d true 0 i| ≤ 2^360 := by
      split
      · norm_num
      · exact num_bound _ _ (by decide) _
    exact (subb (num_bound d false (by decide : 0 ≤ 9) i) h).trans (by norm_num)
  · exact (num_bound d e hp i).trans (by norm_num)

def center (d : Fin 6) (e : Bool) := arg (coord d e)
def product (F : Bessel.Jets) (p : ℕ) (x : ℝ) := B*x*F p x + p*F (p-1) x
def eval (d : Fin 6) (e : Bool) (p i : ℕ) := product (Bessel.K i) p (center d e)
def target (d : Fin 6) (e : Bool) (p i : ℕ) :=
  if p = 0 then eval d false 0 i - (if d.val = 0 then 0 else eval d true 0 i)
  else eval d e p i

lemma center_bounds (d : Fin 6) (e : Bool) : 0 ≤ center d e ∧ center d e ≤ 35 := by
  have a : (coord d e:ℝ) ≤ 35*10^6 := by exact_mod_cast coord_bounds d e
  unfold center arg
  exact ⟨by positivity,by linarith only [a]⟩

lemma num_real (d : Fin 6) (e : Bool) (p i : ℕ) :
    let J := fieldValue (Enclosure.jet (address d e)) i
    (num d e p i:ℝ) / 10^105 = B*center d e * J p + p * J (p-1) := by
  intro J
  have a := arg_eq (coord d e)
  unfold D at a
  push_cast at a
  dsimp only [num,J,fieldValue,Enclosure.value,scaleJ,center]
  push_cast
  rw [←a];ring

theorem num_approx (d : Fin 6) (e : Bool) (hp : p ≤ 9) (hi : i ≤ 2160) :
    |(num d e p i:ℝ) / 10^105 - eval d e p i| ≤ 1/10^75 := by
  have h := all_derivatives (address_lt d e) (show p ≤ 15 by omega) hi
  have h' := all_derivatives (address_lt d e) (show p-1 ≤ 15 by omega) hi
  have bp : |B*center d e| ≤ 36 := by
    obtain ⟨a,b⟩ := center_bounds d e
    norm_num [B,Transition.inflation,abs_of_nonneg a,abs_mul]
    linarith only [b]
  have pp : |(p:ℝ)| ≤ 9 := by
    rw [abs_of_nonneg (by positivity)]
    exact_mod_cast hp
  rw [num_real,eval,product,add_sub_add_comm,←mul_sub,←mul_sub]
  refine (abs_add_le ..).trans ?_
  simp only [abs_mul] at bp ⊢
  refine (add_le_add (mul_le_mul bp h (abs_nonneg _) (by norm_num))
    (mul_le_mul pp h' (abs_nonneg _) (by norm_num))).trans ?_
  norm_num

theorem raw_approx (d : Fin 6) (e : Bool) (hp : p ≤ 9) (hi : i ≤ 2160) :
    |(raw d e p i:ℝ) / 10^105 - target d e p i| ≤ 2/10^75 := by
  by_cases h : p = 0
  · have a := num_approx d false (by decide : 0 ≤ 9) hi
    by_cases v : d.val = 0
    · simp only [raw,target,if_pos h,if_pos v,sub_zero]
      exact a.trans (by norm_num)
    · simp only [raw,target,if_pos h,if_neg v,Int.cast_sub,sub_div]
      rw [sub_sub_sub_comm]
      exact (abs_sub ..).trans ((add_le_add a (num_approx d true (by decide : 0 ≤ 9) hi)).trans
        (by norm_num))
  · simp only [raw,target,if_neg h]
    exact (num_approx d e hp hi).trans (by norm_num)

end
end SphericalDesigns.Construction.Dual
