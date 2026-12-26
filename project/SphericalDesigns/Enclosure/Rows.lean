import SphericalDesigns.Enclosure.JetCheck
import SphericalDesigns.Enclosure.Tables

/-! Signed derivative data, with one check for each of the first
fifteen derivatives. All values use the same scale as J. -/
namespace SphericalDesigns.Construction.Enclosure
open Bessel Real
set_option maxHeartbeats 1800000
set_option maxRecDepth 8192

def jetOK (F : ℕ → ℕ) : Prop :=
  ∀ p : Fin 15, jetTest (2175-p.val) (F p.val) (F (p.val+1)) = true

instance (F : ℕ → ℕ) : Decidable (jetOK F) := by unfold jetOK;infer_instance

noncomputable section
variable {d p k : ℕ} {F : ℕ → ℕ}

def fieldValue (F : ℕ → ℕ) (k p : ℕ) := value (data (F p)) k
def unit (p : ℕ) := ((p:ℝ)+1)/10^80

lemma jet_residual (f : jetOK F) (hp : p < 15) (hk : k+p < 2175) :
    |dim k * fieldValue F k (p+1) - ((k:ℝ)*fieldValue F (k-1) p -
      (k+1)*fieldValue F (k+1) p)| ≤ 1/10^80 := by
  have q := jetTest_spec (by omega : 2175-p ≤ 2175) (f ⟨p,hp⟩) (by omega : k < 2175-p)
  have e := (Int.cast_le (R:=ℝ)).mpr q
  unfold fieldValue value dim scaleJ
  push_cast at e
  rw [abs_le] at e ⊢
  constructor <;> linarith only [e.1,e.2]

lemma jet_increment (f : jetOK F) (hp : p < 15) (hk : k+p < 2175) (x : ℝ)
    (prev : |fieldValue F (k-1) p-K (k-1) p x| ≤ unit p)
    (next : |fieldValue F (k+1) p-K (k+1) p x| ≤ unit p) :
    |fieldValue F k (p+1)-K k (p+1) x| ≤ unit (p+1) := by
  obtain ⟨a,b⟩ := abs_le.mp prev
  obtain ⟨c,t⟩ := abs_le.mp next
  obtain ⟨s,l⟩ := abs_le.mp (jet_residual f hp hk)
  apply le_of_mul_le_mul_left _ (dim_pos k)
  rw [← abs_of_pos (dim_pos k),←abs_mul,abs_of_pos (dim_pos k),mul_sub,K_step,abs_le]
  have kp := Nat.cast_nonneg (α:=ℝ) k
  have kv : 0 ≤ (k:ℝ)+1 := by positivity
  unfold dim unit at *
  push_cast
  constructor <;> linarith only [s,l,kp,mul_le_mul_of_nonneg_left a kp,
    mul_le_mul_of_nonneg_left b kp,mul_le_mul_of_nonneg_left c kv,mul_le_mul_of_nonneg_left t kv]

theorem jet_correct (hd : d < 320) (init : F 0 = vector d) (f : jetOK F)
    (hp : p ≤ 15) (hk : k+p ≤ 2175) :
    |fieldValue F k p-K k p (arg (location d))| ≤ unit p := by
  induction p generalizing k with
  | zero =>
    rw [fieldValue,init,K_zero,unit,Nat.cast_zero,zero_add]
    exact values hd (by omega)
  | succ p ih =>
    exact jet_increment f (by omega) (by omega) _
      (ih (by omega) (by omega)) (ih (by omega) (by omega))

theorem jet_uniform (hd : d < 320) (init : F 0 = vector d) (f : jetOK F)
    (hp : p ≤ 15) (hk : k ≤ 2160) :
    |fieldValue F k p-K k p (arg (location d))| ≤ 1/10^78 := by
  refine (jet_correct hd init f hp (by omega : k+p ≤ 2175)).trans ?_
  have w : (p:ℝ) ≤ 15 := by exact_mod_cast hp
  unfold unit;linarith only [w]

end
end SphericalDesigns.Construction.Enclosure

