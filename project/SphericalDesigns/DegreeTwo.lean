import SphericalDesigns.SphereFormula
open Set MeasureTheory Metric
open scoped BigOperators
namespace SphericalDesigns.DegreeTwo
noncomputable section
set_option maxHeartbeats 2000000
def r : ℝ := Real.sqrt 2 / 2
def h : ℝ := Real.sqrt 3 / 2
lemma rsq : r^2=1/2 := by unfold r;rw [div_pow,Real.sq_sqrt (by norm_num)];norm_num
lemma hsq : h^2=3/4 := by unfold h;rw [div_pow,Real.sq_sqrt (by norm_num)];norm_num
lemma rpos : 0<r := by unfold r;positivity
lemma hpos : 0<h := by unfold h;positivity

def rad : Fin 3 → ℝ := ![1,r,r]
def lat : Fin 3 → ℝ := ![0,r,-r]
def lngx : Fin 3 → ℝ := ![1,-1/2,-1/2]
def lngy : Fin 3 → ℝ := ![0,h,-h]
@[simp] lemma rad0 : rad 0=1 := rfl
@[simp] lemma rad1 : rad 1=r := rfl
@[simp] lemma rad2 : rad 2=r := rfl
@[simp] lemma lat0 : lat 0=0 := rfl
@[simp] lemma lat1 : lat 1=r := rfl
@[simp] lemma lat2 : lat 2=-r := rfl
@[simp] lemma lngx0 : lngx 0=1 := rfl
@[simp] lemma lngx1 : lngx 1=-1/2 := rfl
@[simp] lemma lngx2 : lngx 2=-1/2 := rfl
@[simp] lemma lngy0 : lngy 0=0 := rfl
@[simp] lemma lngy1 : lngy 1=h := rfl
@[simp] lemma lngy2 : lngy 2=-h := rfl
lemma circle_xy (j : Fin 3) : (lngx j)^2+(lngy j)^2=1 := by
  fin_cases j <;> norm_num [lngx,lngy,hsq]
lemma circle_lat (i : Fin 3) : (rad i)^2+(lat i)^2=1 := by
  fin_cases i <;> norm_num [lat,rad,rsq]
def node (p : Fin 3 × Fin 3) : Sphere2 :=
  ⟨Polar.axes3 (rad p.1 * lngx p.2) (rad p.1 * lngy p.2) (lat p.1), by
    rw [mem_sphere_zero_iff_norm]
    apply (sq_eq_sq₀ (norm_nonneg _) zero_le_one).mp
    rw [EuclideanSpace.norm_sq_eq,Fin.sum_univ_three]
    simp [Real.norm_eq_abs,mul_pow]
    linear_combination (rad p.1)^2 * circle_xy p.2 + circle_lat p.1⟩
lemma lat_inj : Function.Injective lat := by
  intro i j hij; fin_cases i <;> fin_cases j <;> norm_num [lat] at * <;> linarith [rpos]
lemma lng_inj {i j : Fin 3} (ax : lngx i=lngx j) (ay : lngy i=lngy j) : i=j := by
  fin_cases i <;> fin_cases j <;> norm_num [lngx,lngy] at * <;> linarith [hpos]
lemma radpos (i : Fin 3) : 0<rad i := by fin_cases i <;> norm_num [rad,rpos]
lemma node_inj : Function.Injective node := by
  rintro ⟨i,j⟩ ⟨i',j'⟩ eqn
  have eqi : i=i' := lat_inj (congrArg (coordinate 2) eqn)
  subst i'
  apply congrArg (fun k : Fin 3 => (i,k))
  apply lng_inj
  · exact mul_left_cancel₀ (radpos i).ne' (congrArg (coordinate 0) eqn)
  · exact mul_left_cancel₀ (radpos i).ne' (congrArg (coordinate 1) eqn)
def nodes (i : Fin 9) : Sphere2 := node (finProdFinEquiv.symm i)
theorem exists_nine : HasSquareDesign 2 := by
  refine ⟨nodes,node_inj.comp finProdFinEquiv.symm.injective,exactTo_of_reduced nodes ?_⟩
  intro a b c ht hc
  let f := fun p : Fin 3 × Fin 3 =>
     (rad p.1*lngx p.2)^a*(rad p.1*lngy p.2)^b*(lat p.1)^c
  change (9:ℝ)⁻¹ * (∑ i : Fin 9, f (finProdFinEquiv.symm i)) - moment a b c = 0
  rw [Equiv.sum_comp, Fintype.sum_prod_type]
  simp only [f,Fin.sum_univ_three]
  obtain ha : a≤2 := by omega
  obtain hb : b≤2 := by omega
  have mz : moment 0 0 0=1 := moment_zero
  have m2a : moment 2 0 0=1/3 := by have hh := pure_even 1; norm_num at hh; exact hh
  have m2b : moment 0 2 0=1/3 := by
    change (∫ p : Sphere2, (coordinate 0 p)^0*(coordinate 1 p)^2*(coordinate 2 p)^0 ∂normalizedArea)=_
    simpa using second_moment 1
  have ox b c : moment 1 b c=0 := odd_x_moment 0 b c
  have oy a c : moment a 1 c=0 := odd_y_moment a 0 c
  have oz a b : moment a b 1=0 := odd_z_moment a b 0
  interval_cases a <;> interval_cases b <;> interval_cases c <;> try omega
  all_goals norm_num [ox,oy,oz,mz,m2a,m2b,mul_pow,rsq,hsq] <;> ring
end
end SphericalDesigns.DegreeTwo
