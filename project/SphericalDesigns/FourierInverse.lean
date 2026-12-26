import SphericalDesigns.UniformGeometry
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.Complex.Trigonometric
open Real
namespace SphericalDesigns.Construction
noncomputable section

def astar : ℝ:=2*π/(5.935:ℝ)
def cellCenter (j:Fin 25):ℝ:=astar+(-960+80*(j.val:ℝ))/1000000

lemma cover25 {a:ℝ} (h:|a-astar|≤1/1000):
   ∃ j:Fin 25,|a-cellCenter j|≤40/1000000 :=by
  let x:=(1000000*(a-astar)+1000)/80
  obtain ⟨ha,hb⟩:=abs_le.mp h
  have hx:0≤x:=by dsimp[x];linarith
  have htop:x≤25:=by dsimp[x];linarith
  by_cases hh:x=25
  · refine ⟨24,?_⟩
    norm_num [cellCenter];rw[abs_le];dsimp[x] at hh;constructor <;>linarith
  · have hlt:x<25:=lt_of_le_of_ne htop hh
    let j:ℕ:=⌊x⌋₊
    have hj : j<25:= (Nat.floor_lt hx).mpr (by exact_mod_cast hlt)
    refine ⟨⟨j,hj⟩,?_⟩
    have ll:(j:ℝ)≤x:=Nat.floor_le hx
    have uu:x<(j:ℝ)+1:=Nat.lt_floor_add_one x
    rw[abs_le];dsimp only[cellCenter];dsimp[x] at ll uu; constructor <;>linarith

/-- Nonzero two-frequency determinant and a large enough sampling period that
the transition duplicates no required frequencies except the central one. -/
theorem inversion_range {a:ℝ} (ha:|a-astar|≤1/1000):
    0<a ∧ 5.929<2*π/a ∧ 2*π/a<5.941 ∧
    1<a*(1-1/20) ∧ 1/2<Real.sin (a/2) :=by
  obtain ⟨al,au⟩ := abs_le.mp ha
  unfold astar at al au
  have L:=pi_gt_d6
  have U:=pi_lt_d6
  norm_num1 at al au L U
  have pos:0<a:=by linarith
  refine ⟨pos,(lt_div_iff₀ pos).mpr (by norm_num1;linarith),(div_lt_iff₀ pos).mpr (by norm_num1;linarith),
    by linarith,?_⟩
  rw[←Real.sin_pi_div_six]
  exact Real.sin_lt_sin_of_lt_of_le_pi_div_two (by linarith) (by linarith) (by linarith)

def twoInverse (r u p:ℝ) (hu hp : ℂ) : ℂ × ℂ :=
  let d:ℂ:=Real.sin (r*(u-p))
  ⟨((Real.sin (r*u):ℂ)*hp-(Real.sin (r*p):ℂ)*hu)/d,
    Complex.I*r*((Real.cos (r*u):ℂ)*hp-(Real.cos (r*p):ℂ)*hu)/d⟩

def linFrequency (r u:ℝ) (X Y:ℂ):ℂ:=(Real.cos (r*u):ℂ)*X+
   Complex.I*(Real.sin (r*u):ℂ)/r*Y

/-- Each alias order is enforced *exactly* at its own frequency, not only to
first order. Source formula (2), p.4. -/
theorem twoInverse_both {r u p:ℝ} (hr:r≠0) (hd:Real.sin (r*(u-p))≠0) (hu hp:ℂ):
  let xy:=twoInverse r u p hu hp
  linFrequency r u xy.1 xy.2=hu ∧ linFrequency r p xy.1 xy.2=hp:=by
  have detR:Real.sin (r*(u-p))=Real.sin (r*u)*Real.cos (r*p)-Real.cos (r*u)*Real.sin (r*p):=by
    rw[mul_sub,Real.sin_sub]
  have detC:=congrArg (fun y:ℝ=>(y:ℂ)) detR
  push_cast only [Complex.ofReal_sub,Complex.ofReal_mul] at detC
  have hc : (Real.sin (r*(u-p)):ℂ)≠0:=Complex.ofReal_ne_zero.mpr hd
  have rc : (r:ℂ)≠0:=Complex.ofReal_ne_zero.mpr hr
  unfold linFrequency twoInverse
  constructor <;> dsimp only <;> field_simp [hc,rc]
  · linear_combination -hu*detC+
       ((Real.sin (r*u):ℂ)*((Real.cos (r*u):ℂ)*hp-(Real.cos (r*p):ℂ)*hu))*Complex.I_sq
  · linear_combination -hp*detC+
       ((Real.sin (r*p):ℂ)*((Real.cos (r*u):ℂ)*hp-(Real.cos (r*p):ℂ)*hu))*Complex.I_sq

end
end SphericalDesigns.Construction
