import SphericalDesigns.Box954.DiagonalResidue
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Complex FiniteBand Staggered SphericalDesigns.Polar
open scoped ComplexConjugate
noncomputable section
set_option maxHeartbeats 1000000
set_option maxRecDepth 32768
lemma negative_lanes{N r:ℕ}(a c:OrderSlot→ℂ){Z:ℂ}{U V:ℝ}
 (h:aliasIx N r (.inr topOrder)= -1)(ha:unsignedRows a topOrder=Z*(U:ℂ))
 (hc:unsignedRows c topOrder=Z*(V:ℂ)):
 ‖jointLane true N r a c (.inr topOrder)‖^2=‖Z‖^2*(U-V)^2/16 ∧
 ‖jointLane false N r a c (.inr topOrder)‖^2=‖Z‖^2*(U+V)^2/16:=by
 have ee:(-1:ℂ)^(-1:ℤ) = -1:=by norm_num
 have p:jointLane true N r a c (.inr topOrder)=conj Z*((U-V:ℝ):ℂ)/4:=by
   unfold jointLane;rw[h,ee];simp only[signedAmp,Sum.elim_inr,ha,hc,map_mul,Complex.conj_ofReal,if_true,Complex.ofReal_sub];ring
 have m:jointLane false N r a c (.inr topOrder)=conj Z*((U+V:ℝ):ℂ)/4:=by
   unfold jointLane;rw[h,ee];simp only[signedAmp,Sum.elim_inr,ha,hc,map_mul,Complex.conj_ofReal,Bool.false_eq_true,if_false,Complex.ofReal_add];ring
 rw[p,m];simp only[norm_div,norm_mul,Complex.norm_conj,Complex.norm_real,Real.norm_eq_abs,Complex.norm_ofNat,div_pow,mul_pow,sq_abs];constructor <;>ring
theorem central_linear_price {N d:ℕ}[NeZero N](lo:1227≤N)(hi:N≤1500)(hd:45≤d)(dir:Bool)
 (a c:OrderSlot→ℂ){Z:ℂ}{U V:ℝ}(ha:unsignedRows a topOrder=Z*(U:ℂ))(hc:unsignedRows c topOrder=Z*(V:ℂ)):
 ‖Z‖^2/8*(positiveRate dir*(U+V)^2-lossRate dir*(U-V)^2)≤
 circularPrice topOrder N d (953:ZMod N) a c dir:=by
 let r:=N-953
 obtain ⟨nz,ne,mag,ap,an,ix⟩:=central_labels lo hi
 obtain ⟨w0,w1⟩:=central_prices lo hi hd dir
 obtain ⟨nm,np⟩:=negative_lanes a c ix ha hc
 unfold circularPrice price
 simp only[nz,if_false,mag,slice_stencil,pairedStencil,bothAtoms,ap,an,if_false,if_true,zero_add]
 rw[nm,np]
 have e:=mul_le_mul_of_nonneg_right w0 (show 0≤‖Z‖^2*(U-V)^2/16 by positivity)
 have f:=mul_le_mul_of_nonneg_right w1 (show 0≤‖Z‖^2*(U+V)^2/16 by positivity)
 nlinarith only[e,f]
def centralU(q:chartCell)(j:Fin 504)(b dir:Bool):ℝ:=
 (if dir then Real.cos (siteAngle q j b) else 1)*dS q j b
def centralZ(y:OscRows 953)(j:Fin 504)(dir:Bool):ℂ:=
 amp953 y*(if dir then (localSourceSign j:ℂ) else Complex.I)
lemma local_top_fact(q:chartCell)(y:OscRows 953)(j:Fin 504)(b dir:Bool):
 unsignedRows (fullCoeff q y j b dir) topOrder=centralZ y j dir*(centralU q j b dir:ℂ):=by
 rw[highest_coefficient];cases dir <;>simp only[centralZ,centralU,localTop,if_true,Bool.false_eq_true,if_false,one_mul,Complex.ofReal_mul] <;>ring
lemma centralZ_size(y:OscRows 953)(j:Fin 504)(dir:Bool):‖centralZ y j dir‖=‖amp953 y‖:=by
 unfold centralZ;rw[norm_mul];cases dir <;>simp only[Bool.false_eq_true,if_false,if_true,Complex.norm_I,mul_one]
 unfold localSourceSign;split_ifs <;>norm_num
theorem joined_central (q:chartCell)(y:OscRows 953)(j:Fin 504){N d:ℕ}[NeZero N](lo:1227≤N)(hi:N≤1500)(hd:45≤d)
 (ha:9/10≤Real.sin (siteAngle q j true))(hc:9/10≤Real.sin (siteAngle q j false)):
 (‖amp953 y‖^2/8)*((21/1000)*(dS q j true+dS q j false)^2) ≤
 circularPrice topOrder N d 953 (fullCoeff q y j true true) (fullCoeff q y j false true) true+
 circularPrice topOrder N d 953 (fullCoeff q y j true false) (fullCoeff q y j false false) false:=by
 have one(dir:Bool):=central_linear_price lo hi hd dir _ _ (local_top_fact q y j true dir) (local_top_fact q y j false dir)
 simp_rw[centralZ_size] at one
 have n:=one true;have e:=one false
 simp only[positiveRate,lossRate,centralU,if_true,if_false,Bool.false_eq_true,one_mul] at n e
 have t:=source_angles_positive q j true
 have u:=source_angles_positive q j false
 have w:=DiagonalBand.central_signed t.1.le u.1.le t.2.le u.2.le ha hc (within_pair q j)
 change (21/1000:ℝ)*(dS q j true+dS q j false)^2≤_ at w
 have c:=mul_le_mul_of_nonneg_left w (show 0≤‖amp953 y‖^2/8 by positivity)
 dsimp only[dS] at n e c ⊢
 linarith only[n,e,c]
#print axioms joined_central
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
