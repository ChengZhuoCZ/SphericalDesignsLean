import SphericalDesigns.Forcing.Body

namespace SphericalDesigns.Construction.Forcing
open Finset Projector Multipliers Stencil SphericalDesigns.VerifiedDot
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 65536
set_option exponentiation.threshold 100000

variable {L n p j : ℕ} {i : Fin 26} {T : Bank} {W : Limits} {s : Bool}
  {x l r : ℝ}

lemma covers_correct (a : Pitch i p) (g : Counts.Grid L n i) (big : 1000 ≤ L)
    (hj : j < 256) (h : Covered T W p) (hl : |l| ≤ r)
    (hx : |10^20*(x-l*initial L n s j)-l*drift T s j*10^9| ≤ r*price T W s j) :
    Near l r (readNum (W.body s).mid j) (readNum (W.body s).rad j) x := by
  obtain ⟨d,u⟩ := h s ⟨j,hj⟩
  apply (Rat.cast_le (K:=ℝ)).mpr at d
  apply (Rat.cast_le (K:=ℝ)).mpr at u
  dsimp only at d u
  push_cast at d u
  have t := initial_range (s:=s) hj a g big
  let m := (readNum (W.body s).mid j:ℝ)
  let v := (readNum (W.body s).rad j:ℝ)
  have y : |initial L n s j*10^20+drift T s j*10^9-m*10^11| ≤ v*10^11-price T W s j := by
    unfold m v
    rw [abs_le]
    constructor <;> linarith only [t.1,t.2,d,u]
  have z := mul_le_mul hl y (abs_nonneg _) ((abs_nonneg _).trans hl)
  rw [←abs_mul] at z
  rw [abs_le] at z hx
  change |10^9*x-l*m| ≤ r*v
  rw [abs_le]; constructor <;> linarith only [hx.1,hx.2,z.1,z.2]

def Within (W : Limits) (l r a b : ℝ) (x : ℕ → ℕ → ℝ) :=
  |l| ≤ r ∧ |a| ≤ r ∧ |b| ≤ r ∧ ∀ k < 18, On l r (W.source k) (subtract a b W x k)

lemma bound_scaled {t : ℝ} (ht : |t| ≤ r) (z : ℤ) : |t*z| ≤ r*(|z|:ℤ) := by
  rw [abs_mul,Int.cast_abs]
  exact mul_le_mul_of_nonneg_right ht (abs_nonneg _)

lemma max_src {a b : ℝ} {x : ℕ → ℕ → ℝ} (h : Within W l r a b x)
    {k : ℕ} (hk : k < 18) (hj : j < 256) : 10^9*|x k j| ≤ r * envelope W k j := by
  obtain ⟨hl,ha,hb,f⟩ := h
  have q := f k hk j hj
  have t := bound_scaled hl (readNum (W.source k).mid j)
  rw [Near,subtract] at q
  rw [envelope,Int.cast_add,Int.cast_add,←abs_of_pos (by norm_num : (0:ℝ)<10^9),←abs_mul]
  by_cases e : k=0
  · rw [if_pos e] at q ⊢
    rw [Int.cast_add]
    have u := bound_scaled ha (readNum W.A j)
    have v := bound_scaled hb (readNum W.B j)
    rw [abs_le] at q t u v ⊢
    constructor <;> linarith only [q.1,q.2,t.1,t.2,u.1,u.2,v.1,v.2]
  · rw [if_neg e] at q ⊢
    rw [Int.cast_zero,add_zero]
    rw [abs_le] at q t ⊢
    constructor <;> linarith only [q.1,q.2,t.1,t.2]

lemma error_factor {k z : ℕ} (h : Accuracy L n T) (a : Reflected T)
    (u s : Bool) (hk : k < 18) (hj : j < 256) (hz : z < j)
    (hx : 10^9*|x| ≤ r * envelope W k z) :
    |10^9*((10^11*localCoeff L n u k s ((j:ℤ)-128-z) - Projector.channel T k s (255-j) z)*x)| ≤
    r * ((envelope W k z * padded 256 (noiseEntry (T (family k) s).d) z j:ℤ):ℝ) := by
  have m := coefficient (l:=(j:ℤ)-128-z) h a u s hk (by rw [abs_le];omega)
  dsimp only at m
  rw [show ((j:ℤ)-128-z+128).toNat=j-z by omega] at m
  have c : Projector.channel T k s (255-j) z = raw (T (family k) s).w (j-z) := by
    rw [Projector.channel,padded,if_pos (by omega),show 255-z-(255-j)=j-z by omega,
      ringEntry,if_neg (by omega)]
    rfl
  rw [padded,if_pos (by omega),noiseEntry,if_neg (by omega),c,Int.cast_mul,Int.cast_add,
    Int.cast_ofNat,mul_comm _ x,←mul_assoc,abs_mul,abs_mul,abs_of_pos (by norm_num : 0 < (10:ℝ)^9)]
  exact (mul_le_mul hx m (abs_nonneg _) ((by positivity : (0:ℝ) ≤ 10^9*|x|).trans hx)).trans_eq (by ring)

end
end SphericalDesigns.Construction.Forcing
