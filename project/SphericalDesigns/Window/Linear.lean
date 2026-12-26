import SphericalDesigns.Window.Address

/-! Joint tail of the eighteen cyclic sources, before applying any
projection row to the physical data. -/
namespace SphericalDesigns.Construction.Window
open Finset Counts Bridge Multipliers Latitude.Kernel
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 65536

open Forcing (axis srcSign axis_abs src_abs coarse exactRow exactSum)
open Projector (family)

def piece (L : ℕ) {n : ℕ} (v : Inputs n) (k : ℕ) :=
  convolve n (width n k) (coeffs (core L n (family k))) (v k)
def signal (L : ℕ) {n : ℕ} (v : Inputs n) := ∑ k ∈ range 18, piece L v k
def Coarse {n : ℕ} (v : Inputs n) (r : ℝ) :=
  ∀ k < 18, ∀ j, |v k j| ≤ r*coarse k
def integrand (L : ℕ) {n : ℕ} (v : Inputs n) (s : Bool) (a : Cycle n) (k : ℕ) (l : ℤ) :=
  c L n (family k) s l * extend (v k) (a-(l:Cycle n))

variable {L n k j : ℕ} {i : Fin 26} {v : Inputs n} {r : ℝ}

lemma joint (g : Grid L n i) (hv : Coarse v r) (hr : 0 ≤ r)
    (s : Bool) (a : Cycle n) (m : ℕ) (σ : ℕ → ℕ → ℤ)
    (inj : ∀ k, Function.Injective (σ k))
    (pick : ∀ k < 18, ∀ l : ℤ, |l| ≤ 126 → extend (v k) (a-(l:Cycle n)) ≠ 0 →
        ∃ j < m, σ k j = l) :
    |signal L v s a - ∑ k ∈ range 18, ∑ j ∈ range m, integrand L v s a k (σ k j)| ≤
      r*(2/10^5) := by
  have t (k : ℕ) (h : k ∈ range 18) :
      |piece L v k s a - ∑ j ∈ range m, integrand L v s a k (σ k j)| ≤
      tail (radius (family k)) 126 * (r*coarse k) := by
    have hd := width_range n k
    have sum : HasSum (integrand L v s a k) (piece L v k s a) :=
      (series g (family k)).infinite (by omega) (v k) s a
    refine cut (decays g (family k) s) sum (by positivity) ?_ (by decide) m (σ k) (inj k) ?_
    · intro l
      rw [integrand,abs_mul]
      exact mul_le_mul (Complex.abs_re_le_norm _) (extend_le (by positivity) (hv k (mem_range.mp h)) _)
        (abs_nonneg _) (norm_nonneg _)
    · intro l hl hne
      exact pick k (mem_range.mp h) l hl (fun z => hne (by rw [integrand,z,mul_zero]))
  simp only [signal,sum_apply,←sum_sub_distrib]
  refine (abs_sum_le_sum_abs ..).trans ((sum_le_sum t).trans ?_)
  calc
    _ = r*(2/(11*126^11))*∑ k ∈ range 18, (coarse k:ℝ)*radius (family k) := by
      rw [mul_sum]
      apply sum_congr rfl;intro k _;rw [tail];push_cast;ring
    _ ≤ _ := (mul_le_mul_of_nonneg_left Forcing.cost_sum (by positivity :
      0 ≤ r*(2/(11*126^11)))).trans (by linarith only [hr])

lemma near (g : Grid L n i) (hn : 528 ≤ n) (hv : Coarse v r) (hr : 0 ≤ r)
    (u s : Bool) (hj : j < 256) :
    |axis u s*signal L v s (point n u ((j:ℤ)-128)) -
      exactSum L n u s j (localInput v u)| ≤ r*(2/10^5) := by
  have z := joint g hv hr s (point n u ((j:ℤ)-128)) j (fun k => label u k j)
    (fun k => unique u k j) (fun k _ l hl ne => read_pos hn v u k hj l hl ne)
  have e : exactSum L n u s j (localInput v u) =
      axis u s*(∑ k ∈ range 18, ∑ d ∈ range j,
        integrand L v s (point n u ((j:ℤ)-128)) k (label u k j d)) := by
    simp only [exactSum,exactRow,mul_sum]
    refine sum_congr rfl fun k _ => sum_congr rfl fun d h => ?_
    rw [integrand,read_local hn v u k j d ((mem_range.mp h).trans hj),Forcing.localCoeff,label]
    ring
  rw [e,←mul_sub,abs_mul,axis_abs,one_mul]
  exact z

def coeffBand (L : ℕ) {n : ℕ} (v : Inputs n) (s : Bool) (a : Cycle n) :=
  ∑ k ∈ range 18, ∑ d ∈ range 255, integrand L v s a k ((d:ℤ)-127)

theorem everywhere (g : Grid L n i) (hv : Coarse v r) (hr : 0 ≤ r)
    (s : Bool) (a : Cycle n) :
    |signal L v s a - coeffBand L v s a| ≤ r*(2/10^5) := by
  refine joint g hv hr s a 255 (fun _ d => (d:ℤ)-127) (fun _ _ _ h => by dsimp only at h; omega) ?_
  intro k _ l h _
  rw [abs_le] at h
  exact ⟨(l+127).toNat,by omega,by dsimp only; omega⟩

end
end SphericalDesigns.Construction.Window
