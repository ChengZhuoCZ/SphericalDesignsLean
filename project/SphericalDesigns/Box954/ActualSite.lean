import SphericalDesigns.Box954.LowPhysicalMotion
import SphericalDesigns.Box954.MotionCatalog
import SphericalDesigns.JointGrid954.Unique.Reality
import SphericalDesigns.Box954.SignedScan
open scoped RealInnerProductSpace
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset
noncomputable section
set_option maxHeartbeats 900000
def siteMass (j:Fin 504):ℝ:=mass j.val
def siteZ(j:Fin 504)(x:ℝ):ℝ:=x/siteMass j
def siteV(j:Fin 504)(x y:ℝ):ℝ:=if (distIx j).val=0 then ((siteZ j x)^2-1/4)/2 else y/siteMass j
/-- These witness data are an actual pair of physical polygons at one permissible
point of the latitude box. There is only one vector field, for all Fourier orders. -/
structure AtSite (j:Fin 504) where
 X:ℝ
 Y:ℝ
 s:ℝ
 inside:(Transition.Geom.atRing (Transition.Geom.Tables.grid sourceIndex) (distIx j)).represented X Y
 shape:s^2=1/4+2*siteV j X Y-(siteZ j X)^2
 a:Ring (firstSize j) (localPhi j (siteZ j X+s))
 b:Ring (secondSize j) (localPhi j (siteZ j X-s))
namespace AtSite
variable {j:Fin 504}
def base(S:AtSite j)(n:ℕ):ℝ:=siteMass j*(rawMoment n (siteZ j S.X) S.s-originLinear n (siteZ j S.X) (siteV j S.X S.Y))
def moved(S:AtSite j)(n:ℕ):ℝ:=(motionNumer n (siteZ j S.X+S.s) S.a.δ+motionNumer n (siteZ j S.X-S.s) S.b.δ)/(n.factorial:ℝ)
def E(S:AtSite j):ℝ:=S.a.power+S.b.power
def allowance(S:AtSite j):ℝ:=S.E/(85/1000:ℝ)^2
theorem Epos(S:AtSite j):0≤S.E:=add_nonneg S.a.power_nonneg S.b.power_nonneg
theorem allowance_pos(S:AtSite j):0≤S.allowance:=div_nonneg S.Epos (sq_nonneg _)
theorem actual_low_base(S:AtSite j)(k:Fin 15):
 (unp cells[j.val]!.1 k.val:ℝ)≤(srcs:ℝ)*S.base (k.val+1) ∧
 (srcs:ℝ)*S.base (k.val+1)≤(unp cells[j.val]!.2.1 k.val:ℝ):=
 Grid.Unique.true_source_range j k S.inside S.shape
theorem actual_low_motion (S:AtSite j)(k:Fin 15)(total:S.E≤(85/1000:ℝ)^2):
 |(srcs:ℝ)*S.moved (k.val+1)|≤(unp cells[j.val]!.2.2 k.val:ℝ)*S.allowance:=by
 have hc:=(offsets_in_band j S.inside S.shape).le
 let T:ℝ:=(Transition.Geom.Raw.threshold (distIx j).val:ℝ)
 have aa:|siteZ j S.X+S.s|≤T:=(abs_add_le _ _).trans hc
 have bb:|siteZ j S.X-S.s|≤T:=(abs_sub _ _).trans hc
 have inp:=paired_motion S.a S.b k.val (siteZ j S.X+S.s) (siteZ j S.X-S.s) T
   ((abs_nonneg _).trans aa) aa bb (local_clear j aa) (local_clear j bb) total
 change |S.moved (k.val+1)|≤radialWeight T k.val*S.E at inp
 have row:motionW (seat j.val) k.val*radius^2≤(unp cells[j.val]!.2.2 k.val:ℚ)/srcs:=
   of_decide_eq_true (all_real_motion_caps j k)
 have t:(radialWeight T k.val)*(85/1000:ℝ)^2≤(unp cells[j.val]!.2.2 k.val:ℝ)/(srcs:ℝ):=by
   rw[actual_weight]
   have rv:=(Rat.cast_le (K:=ℝ)).2 row
   push_cast at rv
   norm_num [radius] at rv ⊢
   exact rv
 have pos:0 < (srcs:ℝ):=by norm_num [srcs]
 have r:radialWeight T k.val*(85/1000:ℝ)^2*(srcs:ℝ)≤(unp cells[j.val]!.2.2 k.val:ℝ):=(le_div_iff₀ pos).1 t
 have b:=mul_le_mul_of_nonneg_right r S.Epos
 rw[abs_mul,abs_of_pos pos];apply (mul_le_mul_of_nonneg_left inp pos.le).trans
 unfold allowance
 rw[←mul_div_assoc,le_div_iff₀ (by norm_num : 0<(85/1000:ℝ)^2)]
 nlinarith only[b]
theorem actual_high (S:AtSite j)(total:S.E≤(85/1000:ℝ)^2)(b:ℕ)(hb:16≤b):
 ‖((S.base b+S.moved b:ℝ):ℂ)‖≤(Beta.Bhat b:ℝ)/b.factorial:=
 one_motion_all_high j S.inside S.shape S.a S.b total b hb
end AtSite
#print axioms AtSite.actual_low_motion
#print axioms AtSite.actual_high
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
