import SphericalDesigns.LatitudeBetaCellsRec
import SphericalDesigns.LatitudeJetReflection
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
open Real Complex Finset
open scoped ComplexConjugate
noncomputable section
theorem breal(r:ℕ)(s:ℝ):betaSeries s r=(br r s:ℂ):=by
 have hj:betaSeries s r=bn r s:=by rw[bn,calc_jet];rfl
 rw[hj];clear hj;symm;apply Complex.conj_eq_iff_re.mp
 unfold bn;rw[map_div₀,Complex.conj_natCast];congr 1
 induction r generalizing s with
 |zero=>rw[←true_beta_jet,iteratedDeriv_zero,real_characteristic,Complex.conj_ofReal]
 |succ r ih=>
  have h:(fun t=>star (Bjet r t))=Bjet r:=funext ih
  have u:=deriv.star (f:=Bjet r) (x:=s)
  rw[h,(Bjet_step r s).deriv] at u;exact u.symm
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
