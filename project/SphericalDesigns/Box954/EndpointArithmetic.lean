import SphericalDesigns.Box954.Near.Input
import Mathlib.Tactic
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real
noncomputable section
set_option maxHeartbeats 650000
/-- Signed port coupling. A common exact endpoint value is eliminated
BEFORE multiplying the individual source contributions by row weights. -/
theorem inside_signed {actual port μ b x mot ax er rlo rhi alo phi ahi ulo uhi:ℝ}
 (equation:actual - μ*port=b+x+ax+er)
 (xlo:ulo≤x) (xhi:x≤uhi) (anchor:|ax|≤mot) (rem:|er|≤ahi)
 (ports:alo≤port ∧ port≤phi)
 (lower:rlo<b+ulo+min (μ*alo) (μ*phi)-(mot+ahi))
 (upper:b+uhi+max (μ*alo) (μ*phi)+(mot+ahi)<rhi):
 rlo<actual ∧ actual<rhi:=by
 have P:min (μ*alo) (μ*phi)≤μ*port ∧ μ*port≤max (μ*alo) (μ*phi):=by
   by_cases pos:0≤μ
   · exact ⟨(min_le_left ..).trans (mul_le_mul_of_nonneg_left ports.1 pos),
       (mul_le_mul_of_nonneg_left ports.2 pos).trans (le_max_right ..)⟩
   · exact ⟨(min_le_right ..).trans (mul_le_mul_of_nonpos_left ports.2 (le_of_not_ge pos)),
       (mul_le_mul_of_nonpos_left ports.1 (le_of_not_ge pos)).trans (le_max_left ..)⟩
 have a:=abs_le.mp anchor;have e:=abs_le.mp rem
 constructor <;>linarith only[e.1,e.2,a.1,a.2,lower,upper,equation,P.1,P.2,xlo,xhi]
/-- A posteriori comparison with the exact two-anchor affine correction.
The same two correction amplitudes have controlled modulus at both ports. -/
theorem anchor_row {p q A B pe qe a δ:ℝ}
 (hp:|p-pe|≤δ)(hq:|q-qe|≤δ)(ha:|A|≤a)(hb:|B|≤a)(da:0≤a) :
 |p*A+q*B|≤(|pe|+|qe|+2*δ)*a:=by
 have pp:|p|≤|pe|+δ:=by have h:=abs_add_le pe (p-pe); rw[show pe+(p-pe)=p by ring] at h;linarith
 have qq:|q|≤|qe|+δ:=by have h:=abs_add_le qe (q-qe); rw[show qe+(q-qe)=q by ring] at h;linarith
 have t:=add_le_add (mul_le_mul_of_nonneg_right pp da) (mul_le_mul_of_nonneg_right qq da)
 have h:|p*A+q*B|≤|p| * a+|q| * a:=by
  calc |p*A+q*B| ≤ |p*A|+|q*B| := abs_add_le ..
       _ = |p| * |A| + |q| * |B| := by rw[abs_mul,abs_mul]
       _ ≤ _ := add_le_add (mul_le_mul_of_nonneg_left ha (abs_nonneg _)) (mul_le_mul_of_nonneg_left hb (abs_nonneg _))
 nlinarith only[h,t]
#print axioms inside_signed
#print axioms anchor_row
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
