import SphericalDesigns.Mass954.SolWords
import SphericalDesigns.SourceSolve954.Hankel
import SphericalDesigns.SourceSolve954.Range
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
open ExactWordConvolution Polynomial Finset SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
set_option maxHeartbeats 1300000
set_option maxRecDepth 65536
lemma fitNx:ZNx < SourceSolve.B104^125:=by decide +kernel
lemma evNx:(vec 125 (selV VN true)).eval (SourceSolve.B104:ℤ)=polyCode 125 ZNx:=eval_phys 125 _ _ fitNx (by decide +kernel)
lemma capNx:∀i:Fin 125,|selV VN true i|≤2^41:=by decide +kernel
lemma fitNy:ZNy < SourceSolve.B104^125:=by decide +kernel
lemma evNy:(vec 125 (selV VN false)).eval (SourceSolve.B104:ℤ)=polyCode 125 ZNy:=eval_phys 125 _ _ fitNy (by decide +kernel)
lemma capNy:∀i:Fin 125,|selV VN false i|≤2^41:=by decide +kernel
lemma fitNn:ZNn<SourceSolve.B104^250:=by decide +kernel
theorem polyNn:HS true true VN+HS true false VN=vec 250 (signed SourceSolve.B104 ZNn):=by
 change vec 125 (selK true true)*vec 125 (selV VN true)+vec 125 (selK true false)*vec 125 (selV VN false)=_
 apply verifyPair (n:=125) (B:=SourceSolve.B104) (A:=2^50) (D:=2^41) (by decide) (by decide) (kb _ _) (kb _ _) (fun i hi=>capNx ⟨i,hi⟩) (fun i hi=>capNy ⟨i,hi⟩) (by norm_num) (by decide)
 rw[evK0,evNx,evK1,evNy,evalWord fitNn]
 change polyCode 125 PolyData.K0*polyCode 125 ZNx+polyCode 125 PolyData.K1*polyCode 125 ZNy=polyCode 250 ZNn
 decide +kernel
lemma fitNs:ZNs<SourceSolve.B104^250:=by decide +kernel
theorem polyNs:HS false true VN+HS false false VN=vec 250 (signed SourceSolve.B104 ZNs):=by
 change vec 125 (selK false true)*vec 125 (selV VN true)+vec 125 (selK false false)*vec 125 (selV VN false)=_
 apply verifyPair (n:=125) (B:=SourceSolve.B104) (A:=2^50) (D:=2^41) (by decide) (by decide) (kb _ _) (kb _ _) (fun i hi=>capNx ⟨i,hi⟩) (fun i hi=>capNy ⟨i,hi⟩) (by norm_num) (by decide)
 rw[evK2,evNx,evBottom,evNy,evalWord fitNs]
 change polyCode 125 PolyData.K2*polyCode 125 ZNx+polyCode 125 PolyData.K0*polyCode 125 ZNy=polyCode 250 ZNs
 decide +kernel
def scoreN(i:ℕ):ℤ:=16*(sc*VN[i]! - signed SourceSolve.B104 (if sel i then ZNn else ZNs) (124-i%125))-(bwords false)[i]!*sc
lemma residualN(i:Fin 250):SourceSolve.residual (bwords false) VN i=scoreN i:=by
 unfold SourceSolve.residual scoreN;rw[action_hankel i]
 cases h:sel i.val <;> simp only[Bool.false_eq_true,↓reduceIte,polyNs,polyNn,coeff_vec,if_pos (show 124-i.val%125<250 by omega)]
lemma fitSx:ZSx < SourceSolve.B104^125:=by decide +kernel
lemma evSx:(vec 125 (selV VS true)).eval (SourceSolve.B104:ℤ)=polyCode 125 ZSx:=eval_phys 125 _ _ fitSx (by decide +kernel)
lemma capSx:∀i:Fin 125,|selV VS true i|≤2^41:=by decide +kernel
lemma fitSy:ZSy < SourceSolve.B104^125:=by decide +kernel
lemma evSy:(vec 125 (selV VS false)).eval (SourceSolve.B104:ℤ)=polyCode 125 ZSy:=eval_phys 125 _ _ fitSy (by decide +kernel)
lemma capSy:∀i:Fin 125,|selV VS false i|≤2^41:=by decide +kernel
lemma fitSn:ZSn<SourceSolve.B104^250:=by decide +kernel
theorem polySn:HS true true VS+HS true false VS=vec 250 (signed SourceSolve.B104 ZSn):=by
 change vec 125 (selK true true)*vec 125 (selV VS true)+vec 125 (selK true false)*vec 125 (selV VS false)=_
 apply verifyPair (n:=125) (B:=SourceSolve.B104) (A:=2^50) (D:=2^41) (by decide) (by decide) (kb _ _) (kb _ _) (fun i hi=>capSx ⟨i,hi⟩) (fun i hi=>capSy ⟨i,hi⟩) (by norm_num) (by decide)
 rw[evK0,evSx,evK1,evSy,evalWord fitSn]
 change polyCode 125 PolyData.K0*polyCode 125 ZSx+polyCode 125 PolyData.K1*polyCode 125 ZSy=polyCode 250 ZSn
 decide +kernel
lemma fitSs:ZSs<SourceSolve.B104^250:=by decide +kernel
theorem polySs:HS false true VS+HS false false VS=vec 250 (signed SourceSolve.B104 ZSs):=by
 change vec 125 (selK false true)*vec 125 (selV VS true)+vec 125 (selK false false)*vec 125 (selV VS false)=_
 apply verifyPair (n:=125) (B:=SourceSolve.B104) (A:=2^50) (D:=2^41) (by decide) (by decide) (kb _ _) (kb _ _) (fun i hi=>capSx ⟨i,hi⟩) (fun i hi=>capSy ⟨i,hi⟩) (by norm_num) (by decide)
 rw[evK2,evSx,evBottom,evSy,evalWord fitSs]
 change polyCode 125 PolyData.K2*polyCode 125 ZSx+polyCode 125 PolyData.K0*polyCode 125 ZSy=polyCode 250 ZSs
 decide +kernel
def scoreS(i:ℕ):ℤ:=16*(sc*VS[i]! - signed SourceSolve.B104 (if sel i then ZSn else ZSs) (124-i%125))-(bwords true)[i]!*sc
lemma residualS(i:Fin 250):SourceSolve.residual (bwords true) VS i=scoreS i:=by
 unfold SourceSolve.residual scoreS;rw[action_hankel i]
 cases h:sel i.val <;> simp only[Bool.false_eq_true,↓reduceIte,polySs,polySn,coeff_vec,if_pos (show 124-i.val%125<250 by omega)]
end SphericalDesigns.Construction.Latitude.PhysicalMass954
