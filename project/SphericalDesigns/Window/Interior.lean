import SphericalDesigns.Window.Tips
namespace SphericalDesigns.Construction.Window
open Finset Counts Bridge Multipliers Latitude.Kernel
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 65536
open Projector (Bank family)
open Forcing (axis axis_abs coarse fine Middle)
variable {L n j k : ℕ} {i : Fin 26} {T : Bank} {v : Inputs n} {r l : ℝ} {h : Bool → ℝ}

def Fine {n : ℕ} (v : Inputs n) (r : ℝ) :=
  ∀ k < 18, ∀ p : Fin (width n k), 64 ≤ p.val → p.val+64 < n → |v k p| ≤ r*fine k/10^6

def Short {n : ℕ} (v : Inputs n) (r : ℝ) (a : Cycle n) (b : Bool) :=
  ∀ k < 18, ∀ w : ℤ, |w| ≤ 64 →
    |extend (v k) (a-(w:Cycle n))| ≤ r*(if b then (fine k:ℝ) else 0)/10^6

lemma phys_short (f : Fine v r) (hr : 0 ≤ r) (j : Fin n) (l : 128 ≤ j.val)
    (u : j.val+128 < n) : Short v r (j.val:Cycle n) true := by
  intro k hk w hw
  rw [if_pos rfl,extend]
  split
  · rename_i a
    refine f k hk ⟨_,a⟩ ?_ ?_ <;>
      rw [abs_le] at hw <;> dsimp only <;>
      rw [←Int.cast_natCast (R:=Cycle n) j.val,←Int.cast_sub,val_int (by omega) (by omega)]
      <;> omega
  · rw [abs_zero];positivity

lemma ext_short (p : Fin (n+1)) (l : 64 ≤ p.val)
    (u : p.val+64 < n) : Short v r (neg p) false := by
  intro k _ w hw
  have z : extend (v k) (neg p-(w:Cycle n)) = 0 := by
    by_contra t
    have m := width_range n k
    obtain ⟨d,a,y⟩ := support _ _ t
    rw [neg_eq,←Int.cast_sub,←Int.cast_natCast (R:=Cycle n) d] at y
    rw [abs_le] at hw
    have h := no_wrap (n:=n) (a:=-(p.val:ℤ)-1-w) (b:=d) (by rw [abs_lt];omega) y
    omega
  simp [z]

lemma band_right (hv : Coarse v r) (hr : 0 ≤ r)
    {a : Cycle n} {b : Bool} (f : Short v r a b)
    (hk : k < 18) (d : ℕ) :
    10^6*|extend (v k) (a-(((d:ℤ)-127:ℤ):Cycle n))| ≤
      r*(Forcing.factor b k (d+1):ℝ) := by
  rw [Forcing.factor]
  split
  · rename_i t
    have q := f k hk ((d:ℤ)-127) (by rw [abs_le];omega)
    rw [le_div_iff₀ (by norm_num : (0:ℝ) < 10^6),mul_comm] at q
    cases b <;> simpa using q
  · have p := extend_le (by positivity : 0 ≤ r*coarse k) (hv k hk) (a-(((d:ℤ)-127:ℤ):Cycle n))
    push_cast at p ⊢;linarith only [p]

theorem band_estimate (A : Accuracy L n T) (H : Middle T) (hv : Coarse v r) (hr : 0 ≤ r)
    {a : Cycle n} {b : Bool} (f : Short v r a b) (s : Bool) :
    |coeffBand L v s a| ≤ r*Forcing.cap s b/10^17 := by
  refine (abs_sum_le_sum_abs ..).trans ?_
  rw [le_div_iff₀ (by norm_num : (0:ℝ) < 10^17)]
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (Forcing.budget H s b) hr)
  rw [sum_mul,mul_sum]
  refine sum_le_sum ?_
  intro k hk
  rw [mul_sum]
  refine (mul_le_mul_of_nonneg_right (abs_sum_le_sum_abs ..) (by norm_num : 0 ≤ (10:ℝ)^17)).trans ?_
  rw [sum_mul]
  refine sum_le_sum ?_
  intro d hd
  have v₁ := Forcing.size_ok A (family k) s (l:=(d:ℤ)-127)
    (by have := mem_range.mp hd;rw [abs_le];omega)
  rw [show ((d:ℤ)-127+128).toNat=d+1 by omega] at v₁
  have v₂ := band_right hv hr f (mem_range.mp hk) d
  have t := mul_le_mul v₁ v₂ (by positivity) (le_trans (by positivity) v₁)
  rw [integrand,abs_mul,Forcing.amount,Int.cast_mul]
  linarith only [t]

theorem short_estimate (g : Grid L n i) (A : Accuracy L n T) (H : Middle T)
    (hv : Coarse v r) (hr : 0 ≤ r) {a : Cycle n} {b : Bool}
    (f : Short v r a b) (s : Bool) :
    |signal L v s a| ≤ r*(2/10^5) + r*Forcing.cap s b/10^17 := by
  have z := abs_add_le (signal L v s a - coeffBand L v s a) (coeffBand L v s a)
  rw [sub_add_cancel] at z
  exact z.trans (add_le_add (everywhere g hv hr s a) (band_estimate A H hv hr f s))

lemma void {s : Bool} (p : Fin (n+1)) (l : 128 ≤ p.val) (u : p.val+128 ≤ n) :
    coeffBand L v s (neg p) = 0 := by
  refine sum_eq_zero fun k _ => sum_eq_zero fun j hj => ?_
  have m := width_range n k
  have a := mem_range.mp hj
  rw [integrand]
  apply mul_eq_zero_of_right
  by_contra ne
  obtain ⟨d,hd,t⟩ := support _ _ ne
  rw [neg_eq,←Int.cast_sub,←Int.cast_natCast (R:=Cycle n) d] at t
  have eq := no_wrap (n:=n) (a:=-(p.val:ℤ)-1-((j:ℤ)-127)) (b:=d) (by rw [abs_lt];omega) t
  omega

end
end SphericalDesigns.Construction.Window
