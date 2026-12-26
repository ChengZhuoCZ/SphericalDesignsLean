import SphericalDesigns.LatitudeMassResonance
import SphericalDesigns.LatitudeMassDFT
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
open Real Complex Finset SphereCert.Support BoxFFT
open scoped ComplexConjugate
noncomputable section
set_option maxHeartbeats 1300000
set_option maxRecDepth 32768
def conjugate (u:Box):Box:=⟨u.re,negB u.im⟩
lemma hcj{q:ℕ}{b:Box}{v:ℂ}(hv:Holds q b v):Holds q (conjugate b) (conj v):=⟨hv.1,negB_sound hv.2⟩
def branch(s:Bool)(u:Box)(j:Bool):Box:=
 let v:=Numeric.divided u 4
 if s then if j then Numeric.rot v else Numeric.neg (Numeric.rot v) else v
lemma branch_equal(s j:Bool)(z:ℂ):
 ((if s then if j then I else -I else 1:ℂ)/4)*z=(if j then (quarter s).2 else (quarter s).1)/2*z:=by
 cases s <;>cases j <;>norm_num[quarter] <;>ring <;>simp
lemma branch_ok{s j:Bool}{q:ℕ}{b:Box}{z:ℂ}(h:Holds q b z):
 Holds q (branch s b j) ((if j then (quarter s).2 else (quarter s).1)/2*z):=by
 rw[←branch_equal];have v:=Numeric.hdiv (d:=4) (by decide) h
 cases s <;>cases j <;>dsimp[branch]
 · convert v using 1;ring
 · convert v using 1;ring
 · convert Numeric.hneg (Numeric.hrot v) using 1;ring
 · convert Numeric.hrot v using 1;ring
def threeInputs(s:Bool)(p q:Box)(x y z:Box):Box:=
 let a:=branch s p false;let b:=branch s q true
 addB (addB (mulB Q300 a x) (mulB Q300 (addB a b) y)) (mulB Q300 b z)
lemma combined(s:Bool){p q x y z:Box}{pp qq xx yy zz:ℂ}
 (a:Holds Q300 p pp)(b:Holds Q300 q qq)(c:Holds Q300 x xx)(d:Holds Q300 y yy)(e:Holds Q300 z zz):
 let u:=(quarter s).1/2*pp;let v:=(quarter s).2/2*qq
 Holds Q300 (threeInputs s p q x y z) (u*xx+(u+v)*yy+v*zz):=by
 have qp:0<(Q300:ℤ):=by decide
 exact hadd (hadd (hmul qp (branch_ok (s:=s) (j:=false) a) c) (hmul qp (hadd (branch_ok (s:=s) (j:=false) a) (branch_ok (s:=s) (j:=true) b)) d)) (hmul qp (branch_ok (s:=s) (j:=true) b) e)
def applyMix(s:Bool)(E plus z minus:Box):Box:=
 Numeric.minus (threeInputs s E (conjugate E) (conjugate plus) (conjugate z) (conjugate minus))
 (threeInputs s (conjugate E) E plus z minus)
lemma mix_physical(s:Bool)(a:ℝ)(k:ℤ){E p z m:Box}(ew:Holds Q300 E (W (a/2) 1))(p1:Holds Q300 p (averaged k a))(p0:Holds Q300 z (averaged k 0))(pm:Holds Q300 m (averaged k (-a))):
 Holds Q300 (applyMix s E p z m) (triple s a k true-triple s a k false):=by
 have ne:=hcj ew;rw[phase_flip] at ne
 have tr:W (-(a/2)) 1=W (a/2) (-1):=by unfold W;push_cast;ring_nf
 have tr':W (-(a/2)) (-1)=W (a/2) 1:=by unfold W;push_cast;ring_nf
 unfold triple applyMix;simp only[ite_true,Bool.false_eq_true,ite_false,tr,tr']
 exact Numeric.hminus (combined s ew ne (hcj p1) (hcj p0) (hcj pm)) (combined s ne ew p1 p0 pm)
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
