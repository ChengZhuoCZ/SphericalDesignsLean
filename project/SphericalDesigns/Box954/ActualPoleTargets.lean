import SphericalDesigns.Box954.Populations
import SphericalDesigns.Box954.Tests
import SphericalDesigns.LatitudePoleNormalization
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real
noncomputable section
set_option maxHeartbeats 850000
def edgeRaw:Transition.Geom.Raw:=Transition.Geom.atRing (Transition.Geom.Tables.grid sourceIndex) 0
theorem edge_data:edgeRaw=⟨606520,638743,0,0⟩:=by decide +kernel
theorem pole_target(j:Fin 504){X Y:ℝ}(e:(distIx j).val=0)
 (inp:(Transition.Geom.atRing (Transition.Geom.Tables.grid sourceIndex) (distIx j)).represented X Y):
 Y=0 ∧ (targetLo:ℝ)≤X^2/(2*(mass j.val:ℝ))-(mass j.val:ℝ)/8 ∧
 X^2/(2*(mass j.val:ℝ))-(mass j.val:ℝ)/8≤(targetHi:ℝ):=by
 have idx:distIx j=0:=Fin.ext e
 have raw:edgeRaw.represented X Y:=by simpa only[idx] using inp
 rw[edge_data] at raw
 rcases raw with ⟨xlo,xhi,ylo,yhi⟩
 norm_num at xlo xhi ylo yhi
 have mp:(if (distIx j).val=0 then mass j.val=13 else 2∣mass j.val):=(Fast.okPopAll j).2.2.1
 have m:mass j.val=13:=by simpa only[if_pos e] using mp
 rw[m];norm_num [targetLo,targetHi]
 have l:606520/10^6≤X:=by linarith only[xlo]
 have r:X≤638743/10^6:=by linarith only[xhi]
 have p:(0:ℝ)≤606520/10^6:=by norm_num
 have xl:=sq_le_sq₀ p (p.trans l) |>.2 l
 have xh:=sq_le_sq₀ (p.trans l) (by positivity : (0:ℝ)≤638743/10^6) |>.2 r
 constructor;· linarith
 constructor <;>nlinarith only[xl,xh]
#print axioms pole_target
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
