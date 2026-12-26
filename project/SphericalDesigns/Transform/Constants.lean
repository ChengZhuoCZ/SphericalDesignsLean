import SphericalDesigns.Transform.Alias
import SphericalDesigns.Bridge.Null

namespace SphericalDesigns.Construction.Transform
open Real Latitude Kernel Operator Bridge Stencil SphericalDesigns.Wind
noncomputable section
set_option maxHeartbeats 1700000
set_option maxRecDepth 32768

def major : Kind → ℝ
  | .exterior _ => 7*10^16
  | .mass => 23*10^16
  | .power _ => 32*10^16
  | .pulse => 21*10^16

def shapeQ (d : ℚ) := d^12+2*∑ i : Fin 12,
    ((12:ℕ).choose (i.val+1):ℚ)*Beta.gammaUpper i*d^(11-i.val)

lemma cap {A d R : ℚ} (r : 0 ≤ R) (h : A*shapeQ d ≤ R*(2*(314/100))^12) :
    tailM A d ≤ (R:ℝ) := by
  have a : (A:ℝ)*shapeR d ≤ (R:ℝ)*(2*(314/100))^12 := by
    apply (Rat.cast_le (K:=ℝ)).mpr at h
    unfold shapeQ at h
    push_cast at h
    exact h
  unfold tailM
  rw [div_le_iff₀ (by positivity)]
  exact a.trans (mul_le_mul_of_nonneg_left
    (pow_le_pow_left₀ (by norm_num) (by linarith only [pi_gt_d6]) _) (by exact_mod_cast r))

lemma mass_cap : tailM 24 (15/2) ≤ 23*10^16 := by
  have e := cap (A:=24) (d:=15/2) (R:=23*10^16) (by norm_num) (by decide +kernel)
  push_cast at e; exact e
lemma ext_cap : tailM 8 5 ≤ 7*10^16 := by
  have e := cap (A:=8) (d:=5) (R:=7*10^16) (by norm_num) (by decide +kernel)
  push_cast at e; exact e
lemma power_cap (k : Fin 15) : (Beta.Mhat (k.val+1):ℝ) ≤ 32*10^16 := by
  have p : ∀ j : Fin 15, Beta.Mhat (j.val+1) ≤ 32*10^16 := by decide +kernel
  simpa using (Rat.cast_le (K:=ℝ)).mpr (p k)

lemma err_major (l : Kind) : err (major l) ≤ 3/10^12 := by
  cases l <;> norm_num [err,major]
lemma err_polar : err polarCap ≤ 3/10^10 := by norm_num [err,polarCap]

def fn (L n : ℕ) (l : Kind) (s : Bool) := actual (ratio L n) (mesh L (2*n+1)) l s
variable {L n : ℕ} {i : Fin 26}

lemma regular (g : Counts.Grid L n i) (l : Kind) (s : Bool) :
    Continuous (fn L n l s) := by
  obtain ⟨p,u,_,d⟩ := params g
  cases l with
  | exterior c => exact (exterior_accurate s c p.le u d).choose
  | power k =>
    change Continuous fun x => Kernel.component s (pairAt _ x (Kernel.source k.val))
    rw [←funext (fun x => base_ident s k.val (ratio L n) x)]
    exact cont_jet (at_chain s k.val _) _
  | mass => exact (mass_accurate s p u g.mesh_product.1.le (by linarith only [g.spacing.2]) d).choose
  | pulse => exact pulse_cont _ _

lemma series (g : Counts.Grid L n i) (l : Kind) :
    Series (coeffs (fn L n l)) (symbol (fn L n l)) := by
  cases l with
  | exterior c => exact exterior_series g c
  | power k => exact power_series g k.val
  | mass => exact mass_series g
  | pulse => exact pulse_series g

lemma tails (g : Counts.Grid L n i) (l : Kind) (s : Bool) :
    Tail (physCoeff (fn L n l s)) (major l) := by
  intro j hj
  have h : j ≠ 0 := by intro p;rw [p,abs_zero] at hj;omega
  cases l with
  | exterior c =>
    exact (exterior_decay_bound g c s j h).trans (div_le_div_of_nonneg_right ext_cap (by positivity))
  | mass =>
    exact (mass_decay_bound g s j h).trans (div_le_div_of_nonneg_right mass_cap (by positivity))
  | power k =>
    exact (power_decay g k.val s j h).trans (div_le_div_of_nonneg_right (power_cap k) (by positivity))
  | pulse =>
    exact (pulse_tail g s hj).trans (div_le_div_of_nonneg_right
      (by norm_num [Characteristic.Pulse.tailConst,major]) (by positivity))

lemma polar_tail (g : Counts.Grid L n i) (s : Bool) :
    Tail (physCoeff (polarFn L n s)) polarCap := by
  intro j hj
  exact polar_decay g s j (by intro p;rw [p,abs_zero] at hj;omega)

end
end SphericalDesigns.Construction.Transform
