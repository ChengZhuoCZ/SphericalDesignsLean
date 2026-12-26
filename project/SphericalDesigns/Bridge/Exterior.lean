import SphericalDesigns.Bridge.Kernels
import SphericalDesigns.LatitudeReflectionCosine

/-! On cosine tests, the half-step transfer represents the exact exterior
columns. On complex tests the corresponding identity uses conjugation. -/
namespace SphericalDesigns.Construction.Bridge
open Real Finset Counts Latitude Kernel SphericalDesigns.Mask.Tail SphericalDesigns.Wind
open Complex (I)
noncomputable section
set_option maxHeartbeats 1500000
variable {L n : ℕ} {i : Fin 26} {k : ℤ}

def transfer (L n : ℕ) : Field (n+1) →ₗ[ℝ] Whole n where
  toFun v := convolve n (n+1) (coeffs (exteriorFn (ratio L n) true)) (v true) +
             convolve n (n+1) (coeffs (exteriorFn (ratio L n) false)) (v false)
  map_add' v w := by simp only [Pi.add_apply,map_add];abel
  map_smul' r v := by simp only [Pi.smul_apply,map_smul,smul_add,RingHom.id_apply]

lemma exterior_eq (g : Grid L n i) (hk : k.natAbs ≤ L-1) (c : Bool) :
    linFrequency (1/2) (k/L) (symbol (exteriorFn (ratio L n) c) (rep n k) true)
      (symbol (exteriorFn (ratio L n) c) (rep n k) false) =
      BoxFFT.phiP (index n k) * reflected (1/2) (k/L) (colX c) (colY c) := by
  have p := params g
  have e := reflection_symbol c p.2.2.1 (by linarith only [p.2.2.2]) (rep_mem n k) _ (wanted g hk)
  rw [freq_eq,show rep n k + shift n k = index n k by rw [rep,sub_add_cancel]] at e
  exact e

lemma negative_read (lp : 0 < (L:ℝ)) (k : ℤ) (p : Fin (n+1)) (x y : ℝ) :
    (read L n k (neg p) x y).re =
      (ψ L n (k/L) p * (I*((k/L:ℝ):ℂ)) * BoxFFT.phiP (index n k) *
        reflected (1/2) (k/L) x y).re := by
  have e : position L n (-(p.val:ℤ)-1) = -(mesh L (2*n+1)*(p.val+1/4)) := by
    unfold position;push_cast;ring
  rw [read,neg_eq,←position_eq lp,e,evaluate,←mul_assoc,ψ,center_eq,wave,wave]
  exact sphere_reflection (1/2) _ _ x y _ p.val (step_eq lp n k)

theorem full_transfer (g : Grid L n i) (hk : k.natAbs ≤ L-1) (v : Field (n+1)) :
    full L n k (transfer L n v) = external L n k v := by
  simp only [transfer,LinearMap.coe_mk,AddHom.coe_mk,map_add,
    (exterior_series g true).convolve g.positive,(exterior_series g false).convolve g.positive,
    exterior_eq g hk,external,Complex.re_sum,←sum_add_distrib]
  apply sum_congr rfl
  intro p _
  rw [negative_read g.positive,←Complex.add_re]
  apply congrArg Complex.re
  simp only [reflected,colX,colY,if_true,Bool.false_eq_true,if_false]
  ring

theorem projected (g : Grid L n i) (hk : k.natAbs ≤ L-1)
    (b : Whole n) (v : Field (n+1)) (solve : outside n (b + transfer L n v) = v) :
    observe L n (k/L) (inside n (b + transfer L n v)) = full L n k b := by
  have h := decompose g.positive k (b + transfer L n v)
  rw [map_add,full_transfer g hk,solve] at h
  exact (add_right_cancel h).symm

end
end SphericalDesigns.Construction.Bridge
