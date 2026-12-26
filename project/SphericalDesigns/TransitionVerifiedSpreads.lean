import SphericalDesigns.AllTransitionMonomials
import SphericalDesigns.TransitionSpreads
namespace SphericalDesigns.Construction.Transition.Geom
open Real Tables
noncomputable section
private lemma witnesses {i:Fin 50}{d:Fin 126}{m:ℝ}
    (small:d.val<21→m=(((Mass.originalMassRows[Mass.rowIx i]!).getD d.val 0:ℕ):ℝ))
    (rounded:21≤d.val→2*(Mass.period i:ℝ)^2*sin (spacing i/(4*Mass.period i))*
      sin (spacing i*(site d.val:ℝ)/Mass.period i)-adjust d.val≤m):
    ((mass0 (index i) d:ℤ):ℝ)≤m ∧ (d.val<21 → m=((mass0 (index i) d:ℤ):ℝ)):=by
  constructor
  · by_cases hh:d.val<21
    · simp[mass0,hh,small hh,index]
    · simp only[mass0,if_neg hh];exact physical_mass (Nat.le_of_lt_succ d.isLt) (rounded (by omega))
  · intro hh;simp[mass0,hh,index,small hh]

theorem true_monomial_majorant {i:Fin 50}{d:Fin 126}{m X Y:ℝ}
    (inside:(atRing (grid (index i)) d).represented X Y)
    (small:d.val<21→m=(((Mass.originalMassRows[Mass.rowIx i]!).getD d.val 0:ℕ):ℝ))
    (rounded:21≤d.val→2*(Mass.period i:ℝ)^2*sin (spacing i/(4*Mass.period i))*
      sin (spacing i*(site d.val:ℝ)/Mass.period i)-adjust d.val≤m):
    let z:=X/m;let v:=if d.val=0 then (z^2-(1/4))/2 else Y/m
    |z|+sqrt (1/4+2*|v|+z^2)<9/10:=by
  obtain ⟨a,b⟩:=witnesses small rounded
  exact Raw.monomial_scale _ (all_grid (index i) d) (all_monomials (index i) d) inside a b

/-- From a physical ring no nearer the selected pole than d₀ and no farther
than the equator, deduce the population lower at d₀. This is what permits
the last stored coordinate to cover an entire unbounded central group. -/
lemma bulk_lower {i:Fin 50}{d n:ℕ}(dmax:d≤125)(ds:21<d)(dn:d≤n){m:ℝ}
    (equator:spacing i*(site n:ℝ)/Mass.period i≤π/2)
    (rounded:2*(Mass.period i:ℝ)^2*sin (spacing i/(4*Mass.period i))*
      sin (spacing i*(site n:ℝ)/Mass.period i)-2≤m):
    (integerLow d:ℝ)≤m:=by
  have hp:0<spacing i:=by have h:=(spacing_range i).1;norm_num[minH] at h;linarith
  have lp:950≤(Mass.period i:ℝ):=by exact_mod_cast (show 950≤Mass.period i by unfold Mass.period;omega)
  have l0:0<(Mass.period i:ℝ):=by linarith
  have mono:(site d:ℝ)≤(site n:ℝ):=by unfold site;push_cast;exact_mod_cast (show (d:ℝ)+3/4≤n+3/4 by exact_mod_cast add_le_add_right (show (d:ℝ)≤n by exact_mod_cast dn) (3/4))
  have non:0≤spacing i*(site d:ℝ)/Mass.period i:=by unfold site;push_cast;positivity
  have a:sin (spacing i*(site d:ℝ)/Mass.period i) ≤ sin (spacing i*(site n:ℝ)/Mass.period i):=
    sin_le_sin_of_le_of_le_pi_div_two (by linarith[pi_pos]) equator (by gcongr)
  have ha:spacing i/(4*Mass.period i)≤π:=by
    have h:=(spacing_range i).2;norm_num[maxH] at h
    apply (div_le_iff₀ (by positivity)).2;nlinarith only[lp,h,mul_le_mul_of_nonneg_right pi_gt_three.le l0.le]
  have sp:0≤sin (spacing i/(4*Mass.period i)):=sin_nonneg_of_nonneg_of_le_pi (by positivity) ha
  apply physical_mass dmax
  have adj:adjust d=2:=by simp[adjust,show d≠21 by omega]
  rw[adj];push_cast
  linarith only[rounded,mul_le_mul_of_nonneg_left a (show 0≤2*(Mass.period i:ℝ)^2*sin (spacing i/(4*Mass.period i)) by positivity)]

theorem true_terminal_spread {i:Fin 50}{n:ℕ}(dn:125≤n){m X Y:ℝ}
    (inside:(atRing (grid (index i)) 125).represented X Y)
    (equator:spacing i*(site n:ℝ)/Mass.period i≤π/2)
    (rounded:2*(Mass.period i:ℝ)^2*sin (spacing i/(4*Mass.period i))*
      sin (spacing i*(site n:ℝ)/Mass.period i)-2≤m):
    1900<m ∧ |X|<10 ∧ |Y|<22 ∧ |X/m|+sqrt ((m+1)/(m-1))*sqrt (1/4+2*(Y/m)-(X/m)^2)<6/10:=by
  apply Raw.spread125 (all_grid (index i) 125) (all_monomials (index i) 125) inside
  change (integerLow 125:ℝ)≤m
  exact bulk_lower (by decide) (by decide) dn equator rounded
end
end SphericalDesigns.Construction.Transition.Geom
