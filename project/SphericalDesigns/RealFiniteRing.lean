import SphericalDesigns.RealRingEnergy
import SphericalDesigns.PolygonPhase
namespace SphericalDesigns.Construction
open Finset Complex ZMod SphericalDesigns.Polar Latitude.PhysicalMass954.BoxCert
noncomputable section
variable {N:ℕ} [NeZero N] {I:Type*} [Fintype I]
lemma zfin_sum {G:Type*}[AddCommMonoid G](f:ZMod N→G):
 (∑i:Fin N,f (i.val:ZMod N))=∑j,f j:=by
 apply Fintype.sum_equiv (ZMod.finEquiv N).toEquiv
 intro j
 apply congrArg f
 cases N with
 | zero=>exact False.elim (NeZero.ne 0 rfl)
 | succ n=>exact ZMod.natCast_zmod_val (n:=n+1) j
lemma char_phase (a:ℕ)(s:ℝ)(n:Fin N):
 phase a (polygonAngle N s n)=stdAddChar ((a:ZMod N)*(n.val:ZMod N))*phase a (anchorAngle N s):=by
 rw[phaseat,nat_character,Nat.mul_comm a n.val]
def ringEval (o:I→ℕ)(a:I→ℂ)(s:ℝ)(n:Fin N):ℝ:=(∑i,a i*phase (o i) (polygonAngle N s n)).re
def foldedAmplitudes(o:I→ℕ)(a:I→ℂ)(s:ℝ):ZMod N→ℂ:=
 phaseFold (fun i=>(o i:ZMod N)) (fun i=>a i*phase (o i) (anchorAngle N s))
lemma polygon_real(o:I→ℕ)(a:I→ℂ)(s:ℝ)(n:Fin N):
 ringEval o a s n=realRing (fun i=>(o i:ZMod N)) (fun i=>a i*phase (o i) (anchorAngle N s)) (n.val:ZMod N):=by
 unfold ringEval realRing
 apply congrArg Complex.re;apply sum_congr rfl;intro i _
 rw[char_phase];ring
lemma polygon_energy(o:I→ℕ)(a:I→ℂ)(s:ℝ):
 (∑n:Fin N,(ringEval o a s n)^2)=(N:ℝ)*∑r:ZMod N,‖foldedAmplitudes o a s r‖^2:=by
 simp_rw[polygon_real]
 exact (zfin_sum (fun r=>(realRing (fun i=>(o i:ZMod N)) (fun i=>a i*phase (o i) (anchorAngle N s)) r)^2)).trans (real_ring_energy _ _)
lemma polygon_centered(o:I→ℕ)(a:I→ℂ)(s:ℝ):
 (∑n:Fin N,(ringEval o a s n-(∑h:Fin N,ringEval o a s h)/(N:ℝ))^2)=
 (N:ℝ)*∑r:ZMod N,‖nonconstant (foldedAmplitudes o a s) r‖^2:=by
 let f:=realRing (fun i=>(o i:ZMod N)) (fun i=>a i*phase (o i) (anchorAngle N s))
 simp_rw[polygon_real]
 change (∑n:Fin N,(f (n.val:ZMod N)-(∑h:Fin N,f (h.val:ZMod N))/(N:ℝ))^2)=_
 rw[zfin_sum f]
 exact (zfin_sum (fun r=>(f r-(∑h,f h)/(N:ℝ))^2)).trans (real_centered_energy _ _)
#print axioms polygon_energy
#print axioms polygon_centered
end
end SphericalDesigns.Construction
