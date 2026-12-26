import SphericalDesigns.Bridge.Expansion
import SphericalDesigns.LatitudeCosineArea

/-! Physical latitude equation in the scaling of the Fourier inversion.
Here the character includes the three-quarter step of the true centers. -/
namespace SphericalDesigns.Construction.Bridge
open Real Finset Counts SphericalDesigns.Mask.Tail Latitude
open Complex (I)
open Latitude.PhysicalMass954 (latitudeAfter)
noncomputable section
set_option maxHeartbeats 2000000

abbrev Field (n : ℕ) := Bool → Fin n → ℝ

def trial (L n : ℕ) (i : Fin 26) (X Y : ℕ → ℝ) : Field n :=
  fun b j => if b then X j else actualY L n i X Y j

def ψ (L n : ℕ) (u : ℝ) (j : ℕ) := wave (u*centerAt L (2*n+1) j)

def evaluate (u : ℝ) (x y : ℝ) : ℂ := I*(u:ℂ)*linFrequency (1/2) u x y

def observe (L n : ℕ) (u : ℝ) : Field n →ₗ[ℝ] ℝ where
  toFun f := (∑ j : Fin n, ψ L n u j * evaluate u (f true j) (f false j)).re
  map_add' f g := by
    simp only [Pi.add_apply,evaluate,linFrequency,Complex.ofReal_add,mul_add,
      sum_add_distrib,Complex.add_re]
    ring
  map_smul' c f := by
    simp only [Pi.smul_apply,smul_eq_mul,RingHom.id_apply,Complex.re_sum,mul_sum]
    apply sum_congr rfl
    intro j _
    rw [← Complex.re_ofReal_mul]
    apply congrArg Complex.re
    unfold evaluate linFrequency
    push_cast
    ring

def rest (L n : ℕ) (u : ℝ) (m : ℕ → ℝ) :=
  (∑ j : Fin n, ψ L n u j * ((m j:ℂ)*(cos (u/2):ℂ))).re

def term (L n : ℕ) (u : ℝ) (b : ℕ) (f : Fin n → ℝ) : ℂ :=
  ∑ j : Fin n, ψ L n u j * ((I*(u:ℂ))^b*(f j:ℂ))

variable {L n : ℕ} {i : Fin 26}

lemma lin_eq (L n : ℕ) (i : Fin 26) (X Y : ℕ → ℝ) (u : ℝ) :
    (∑ j : Fin n, ψ L n u j * lin L n i X Y u j).re =
      rest L n u (fun j => mass L n i j) + observe L n u (trial L n i X Y) := by
  simp only [lin,mul_add,sum_add_distrib,Complex.add_re,rest,observe,LinearMap.coe_mk,
    AddHom.coe_mk,evaluate,trial,if_true,Bool.false_eq_true,if_false,Complex.ofReal_natCast]

lemma moved_scaled (lp : 0 < (L:ℝ)) (X Y : ℕ → ℝ) (w : Motion.space L n i)
    (a : Vertex L n i) :
    centerAt L (2*n+1) a.1.val + displacement X Y w a =
      L*latitudeAfter L (Motion.angle X Y a) (w.val (a,true)) (w.val (a,false)) := by
  unfold displacement Motion.drift
  rw [mul_sub,Motion.angle,mul_div_cancel₀ _ lp.ne',ordinate]
  unfold Motion.offset
  ring

lemma actual (lp : 0 < (L:ℝ)) (X Y : ℕ → ℝ) (w : Motion.space L n i) (k : ℤ) :
    (∑ j : Fin n, ψ L n (k/L) j *
      ∑ t : Counts.Group L n i j, wave ((k/L:ℝ)*displacement X Y w ⟨j,t⟩)).re =
      Motion.cosine X Y w k := by
  rw [Motion.cosine,Fintype.sum_sigma,Complex.re_sum]
  apply sum_congr rfl
  intro j _
  rw [mul_sum,Complex.re_sum]
  apply sum_congr rfl
  intro t _
  rw [ψ,←wave_add,wave_re,←mul_add,moved_scaled lp X Y w ⟨j,t⟩,←mul_assoc,div_mul_cancel₀ _ lp.ne']

theorem equation (g : Grid L n i) (X Y : ℕ → ℝ) (w : Motion.space L n i) (k : ℤ) :
    let u := (k:ℝ)/L
    HasSum (fun b : ℕ => (term L n u (b+1) (fun j => source X Y w j (b+1))).re)
      (Motion.cosine X Y w k -
        (rest L n u (fun j => mass L n i j) + observe L n u (trial L n i X Y))) := by
  intro u
  have h := hasSum_sum (s:=univ) (f:=fun (j : Fin n) (b : ℕ) =>
      ψ L n u j * ((I*(u:ℂ))^b*(source X Y w j b : ℂ)))
    (fun j _ => (expansion g X Y w j u).mul_left (ψ L n u j))
  simp only [mul_sub,sum_sub_distrib] at h
  have r := Complex.hasSum_re h
  rw [Complex.sub_re,actual g.positive,lin_eq] at r
  have z := (hasSum_nat_add_iff' 1).mpr r
  simpa only [term,sum_range_one,source_zero,Complex.ofReal_zero,mul_zero,sum_const_zero,
    Complex.zero_re,sub_zero] using z

theorem zonal (g : Grid L n i) (X Y : ℕ → ℝ) (w : Motion.space L n i)
    (h : ∀ k : ℤ, k.natAbs ≤ L-1 →
      let u := (k:ℝ)/L
      HasSum (fun b : ℕ => (term L n u (b+1) (fun j => source X Y w j (b+1))).re)
       ((L:ℝ)^2*(if Even k then 1/(1-(k:ℝ)^2) else 0) -
        (rest L n u (fun j => mass L n i j) + observe L n u (trial L n i X Y)))) :
    Motion.Zonal X Y w := by
  intro k hk
  rw [SphericalDesigns.Polar.angular_target]
  exact sub_left_inj.mp ((equation g X Y w k).unique (h k hk))

end
end SphericalDesigns.Construction.Bridge

