import SphericalDesigns.Gram.Bound

/-! Translate the signed weights of the real plan into rationals.
The two channels use the same fifteen derivative columns. -/
namespace SphericalDesigns.Construction.Gram
open Arc Bessel Finset
set_option maxHeartbeats 1500000
set_option maxRecDepth 18000

structure Spec where
  r : Fin 4
  a : ℕ
  h : ℕ
  tune : Label → ℚ

namespace Spec
variable (S : Spec)

def sc (d : ℕ) (e i : Bool) :=
  if d = 0 ∧ i then (0:ℚ) else scalar S.r S.a S.h d e i

def rho (d : ℕ) (e i : Bool) :=
  if d = 0 ∧ i then (1:ℚ) else max (1/1000) (min 1 (S.tune (d,e,i)))

def weight (d : ℕ) (e i : Bool) :=
  let w := S.sc d e i
  w - S.rho d e i * |w|

def tax (d : ℕ) (e i : Bool) :=
  let w := S.sc d e i
  |w|/S.rho d e i-w

def price (d : ℕ) (e i : Bool) (p : ℕ) :=
  S.tax d e i * (widthQ d e i / (999/1000)) * hQ d e i p

def cost (d : ℕ) (e : Bool) (p : ℕ) :=
  if p < 15 then -(S.price d e false p + S.price d e true p)
  else S.weight d e (p == 16)

def w (d : ℕ) (e : Bool) (p : ℕ) := floor (10^32*S.cost d e p)

noncomputable section

def tuning : Tuning := fun j => S.tune j
def channel (d : ℕ) (e i : Bool) := plan S.r S.a S.h S.tuning (d,e,i)

lemma channel_box (d : ℕ) (e i : Bool) : (S.channel d e i).box = box d ∧
    (S.channel d e i).east = e ∧ (S.channel d e i).η = epsilon e := by
  unfold channel plan
  dsimp only
  split <;> exact ⟨rfl,rfl,rfl⟩

lemma sc_cast (d : ℕ) (e i : Bool) : (S.sc d e i:ℝ) = (S.channel d e i).W := by
  simp only [channel,plan,sc]
  split <;> simp

lemma rho_cast (d : ℕ) (e i : Bool) : (S.rho d e i:ℝ) = (S.channel d e i).ρ := by
  simp only [channel,plan,rho,tuning]
  split <;> simp [clip]

lemma weight_cast (d : ℕ) (e i : Bool) :
    (S.weight d e i:ℝ) = (S.channel d e i).weight := by
  simp only [weight,Rat.cast_sub,Rat.cast_mul,Rat.cast_abs,sc_cast,rho_cast,Row.weight]

lemma tax_cast (d : ℕ) (e i : Bool) : (S.tax d e i:ℝ) = (S.channel d e i).penalty := by
  simp only [tax,Rat.cast_sub,Rat.cast_div,Rat.cast_abs,sc_cast,rho_cast,Row.penalty]

lemma price_cast (d : ℕ) (e i : Bool) (p : ℕ) :
    (S.price d e i p:ℝ) = (S.channel d e i).price p := by
  unfold price
  push_cast
  rw [h_cast,tax_cast,width_cast,Row.price,Row.width]
  by_cases z : d = 0 ∧ i
  · have ha : (S.channel d e i).W = 0 := by simp [channel,plan,z]
    simp [Row.penalty,ha]
  · have ha : (S.channel d e i).diff = i := by simp [channel,plan,z]
    obtain ⟨b,_,u⟩ := S.channel_box d e i
    rw [ha,b,u]
    norm_num

variable {d p : ℕ}
lemma sc_bound (hd : d < 304) (e i : Bool) : |(S.sc d e i:ℝ)| ≤ 10^7 := by
  unfold sc
  split
  · norm_num
  · exact (scalar_abs hd ..).trans (size_small hd)

lemma rho_limits (d : ℕ) (e i : Bool) : 1/1000 ≤ (S.rho d e i:ℝ) ∧ (S.rho d e i:ℝ) ≤ 1 := by
  unfold rho
  split
  · norm_num
  · push_cast;exact clip_pos _

lemma weight_bound (hd : d < 304) (e i : Bool) : |(S.weight d e i:ℝ)| ≤ 2*10^7 := by
  obtain ⟨p,u⟩ := S.rho_limits d e i
  have a := S.sc_bound hd e i
  unfold weight
  dsimp only
  push_cast
  refine (abs_sub ..).trans ?_
  rw [abs_mul,abs_abs,abs_of_nonneg (show 0 ≤ (S.rho d e i:ℝ) by linarith only [p])]
  exact (add_le_add a (mul_le_mul u a (abs_nonneg _) zero_le_one)).trans (by norm_num)

lemma tax_bound (hd : d < 304) (e i : Bool) : |(S.tax d e i:ℝ)| ≤ 2*10^10 := by
  obtain ⟨p,_⟩ := S.rho_limits d e i
  have a := S.sc_bound hd e i
  unfold tax
  dsimp only
  push_cast
  refine (abs_sub ..).trans ?_
  rw [abs_div,abs_abs,abs_of_nonneg (show 0 ≤ (S.rho d e i:ℝ) by linarith only [p])]
  exact (add_le_add (div_le_div₀ (by norm_num) a (by norm_num) p) a).trans (by norm_num)

lemma price_bound (hd : d < 304) (e i : Bool) (hp : p ≤ 14) :
    |(S.price d e i p:ℝ)| ≤ 10^15 := by
  by_cases nz : d = 0 ∧ i
  · simp [price,tax,sc,nz]
  have x : |(widthQ d e i:ℝ)| ≤ 600 := by
    rw [width_cast]
    refine (abs_sum_le_sum_abs ..).trans ((sum_le_sum (g:=fun _ => (40:ℝ))
        (fun k h => h_bound hd nz e (Nat.le_of_lt_succ (mem_range.mp h)))).trans ?_)
    norm_num [count]
  unfold price
  push_cast
  rw [abs_mul,abs_mul,abs_div,h_cast]
  exact (mul_le_mul (mul_le_mul (S.tax_bound hd e i) (div_le_div_of_nonneg_right x (abs_nonneg _))
    (by positivity) (by norm_num)) (h_bound hd nz e hp) (abs_nonneg _) (by positivity)).trans
      (by norm_num)

lemma cost_bound (hd : d < 304) (e : Bool) (p : ℕ) : |(S.cost d e p:ℝ)| ≤ 10^16 := by
  unfold cost
  split
  · next hp =>
    rw [Rat.cast_neg,abs_neg,Rat.cast_add]
    exact (abs_add_le ..).trans ((add_le_add (S.price_bound hd e false (by omega))
      (S.price_bound hd e true (by omega))).trans (by norm_num))
  · exact (S.weight_bound hd ..).trans (by norm_num)

lemma w_error (d : ℕ) (e : Bool) (p : ℕ) :
    |(S.w d e p:ℝ)/10^32-(S.cost d e p:ℝ)| ≤ 1/10^32 := by
  have h := floor_error (10^32*S.cost d e p)
  change |(S.w d e p:ℝ)-((10^32*S.cost d e p:ℚ):ℝ)| ≤ 1 at h
  rw [Rat.cast_mul,abs_le] at h
  push_cast at h
  rw [abs_le]
  constructor <;> linarith! only [h.1,h.2]

end
end Spec
end SphericalDesigns.Construction.Gram
