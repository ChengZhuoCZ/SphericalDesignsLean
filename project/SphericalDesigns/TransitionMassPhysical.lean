import SphericalDesigns.TransitionRowLookup
import SphericalDesigns.TransitionGeometry
namespace SphericalDesigns.Construction.Transition.Geom
open Real
noncomputable section
def spacing (i:Fin 50) : ℝ:=2*π*(Mass.period i:ℝ)/(Mass.frequency (Mass.period i):ℝ)
private theorem numerics : ∀i:Fin 50,0<Mass.frequency (Mass.period i) ∧
    5929*1000*Mass.frequency (Mass.period i) ≤ 6283184*Mass.period i ∧
    6283186*Mass.period i ≤ 5941*1000*Mass.frequency (Mass.period i):=by decide
/-- True spacings derived from the actual nearest odd frequencies, not
an arbitrary parameter asserted to be in the correct numerical interval. -/
theorem spacing_range (i:Fin 50):(minH:ℝ)≤spacing i ∧ spacing i≤(maxH:ℝ):=by
  obtain ⟨p,l,u⟩:=numerics i
  have q:(0:ℝ)<Mass.frequency (Mass.period i):=by exact_mod_cast p
  have Lp:(0:ℝ)<Mass.period i:=by unfold Mass.period;positivity
  have l':(5929000:ℝ)*Mass.frequency (Mass.period i) ≤ 6283184*Mass.period i:=by exact_mod_cast l
  have u':(6283186:ℝ)*Mass.period i ≤ 5941000*Mass.frequency (Mass.period i):=by exact_mod_cast u
  constructor
  · unfold spacing minH;push_cast;apply (le_div_iff₀ q).mpr
    nlinarith [mul_lt_mul_of_pos_right pi_gt_d6 Lp]
  · unfold spacing maxH;push_cast;apply (div_le_iff₀ q).mpr
    nlinarith [mul_lt_mul_of_pos_right pi_lt_d6 Lp]
theorem physical_mass {i:Fin 50}{d:ℕ}(hd:d≤125){m:ℝ}
    (rounded:2*(Mass.period i:ℝ)^2*sin (spacing i/(4*Mass.period i))*
      sin (spacing i*(site d:ℝ)/Mass.period i)-adjust d≤m): (integerLow d:ℝ)≤m:=
  lower_mass d hd (spacing_range i).1 (spacing_range i).2
    (by exact_mod_cast (show 950≤Mass.period i by unfold Mass.period;omega)) rounded
end
end SphericalDesigns.Construction.Transition.Geom
