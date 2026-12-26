import SphericalDesigns.Box954.OrderFrameSlices
import SphericalDesigns.Box954.DiagonalAngles
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Complex FiniteBand Staggered SphericalDesigns.Polar
open scoped ComplexConjugate
noncomputable section
set_option maxRecDepth 32768
set_option maxHeartbeats 850000
def topOrder:Fin 953:=⟨952,by decide⟩
def topSlot:OrderSlot:=⟨topOrder,⟨952,by decide⟩⟩
theorem only_top(i:OrderSlot):orderKey i=topOrder ↔ i=topSlot:=by
 constructor
 · intro z;rcases i with ⟨⟨d,hd⟩,⟨a,ha⟩⟩
   change a<d+1 at ha
   have g:a=952:=congrArg Fin.val z
   have dd:d=952:=by omega
   subst a;subst d;rfl
 · rintro rfl;rfl
lemma evalTop(a:OrderSlot→ℂ):unsignedRows a topOrder=a topSlot:=by
 unfold unsignedRows groupAmp
 have s:univ.filter (fun i:OrderSlot=>orderKey i=topOrder)={topSlot}:=by ext i;simp [only_top]
 rw[s,sum_singleton]
def topV (y:OscRows 953):ℂ:=conj (complexTest y topSlot.1 topSlot.2)
def amp953(y:OscRows 953):ℂ:=topV y*((realModeNorm 953*DiagonalBand.factor 953/954:ℝ):ℂ)
def dS(q:chartCell)(j:Fin 504)(b:Bool):ℝ:=Real.sin (siteAngle q j b)^952
def localTop(q:chartCell)(y:OscRows 953)(j:Fin 504)(b north:Bool):ℂ:=
 amp953 y*(dS q j b:ℂ)*(if north then ((localSourceSign j*Real.cos (siteAngle q j b):ℝ):ℂ) else Complex.I)
theorem highest_coefficient(q:chartCell)(y:OscRows 953)(j:Fin 504)(b north:Bool):
 unsignedRows (fullCoeff q y j b north) topOrder=localTop q y j b north:=by
 rw[evalTop]
 have h:=source_angles_positive q j b
 have z:=DiagonalBand.physical_diag (m:=953) (Real.sin_pos_of_pos_of_lt_pi h.1 h.2).ne'
 change _=_
 cases north
 · change topV y*(((1/954*realModeNorm 953*eastCol 953 0 (siteAngle q j b):ℝ):ℂ)*Complex.I)= _
   rw[z.1];unfold localTop amp953 dS;simp only[Bool.false_eq_true,if_false];push_cast;ring
 · change topV y*((localSourceSign j/954*realModeNorm 953*northCol 953 0 (siteAngle q j b):ℝ):ℂ)=_
   rw[z.2];unfold localTop amp953 dS;simp only[if_true];push_cast;ring
theorem slice_top_norm(y:OscRows 953):‖slice topOrder y‖^2=‖topV y‖^2:=by
 rw[test_norm]
 have eq:(∑d:Fin 953,∑m:Fin (d.val+1),‖complexTest (slice topOrder y) d m‖^2)=
  ∑s:OrderSlot,‖complexTest (slice topOrder y) s.1 s.2‖^2:=(Fintype.sum_sigma (fun s:OrderSlot=>‖complexTest (slice topOrder y) s.1 s.2‖^2)).symm
 rw[eq]
 have one(s:OrderSlot):‖complexTest (slice topOrder y) s.1 s.2‖^2=if s=topSlot then ‖topV y‖^2 else 0:=by
  rw[slice_read];by_cases h:s=topSlot
  · subst s;simp[topV,(only_top topSlot).2 rfl]
  · simp[h,mt (only_top s).1 h]
 simp_rw[one];simp
lemma amp_size(y:OscRows 953):
 ‖amp953 y‖^2=‖topV y‖^2*2*(DiagonalBand.factor 953)^2/954^2:=by
 unfold amp953;rw[norm_mul,mul_pow,Complex.norm_real,Real.norm_eq_abs,sq_abs]
 simp only[realModeNorm,show (953:ℕ)≠0 by decide,if_false,div_pow,mul_pow,Real.sq_sqrt (by norm_num:0≤(2:ℝ))];ring
#print axioms highest_coefficient
#print axioms slice_top_norm
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
