import SphericalDesigns.Box954.EndpointArithmetic
import SphericalDesigns.Box954.LightAll
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real NearPartial
noncomputable section
set_option maxHeartbeats 950000
set_option maxRecDepth 65536
def rowC(r:ℕ):ℕ:=if r<58 then 0 else 1
def rowD(r:ℕ):ℕ:=r%58
def muQ(r:ℕ):ℚ:=(muls[r]!:ℚ)/mux
def nearBaseQ(r:ℕ)(s:Bool):ℚ:=
 let c:=rowC r;let d:=rowD r;let μ:=muQ r
 (if s && c==0 then -1 else 1)*bas c (if s then 503-d else d)-μ*bas 1 (if s then 503 else 0)
def rowScale:ℚ:=(mux:ℚ)*dex*dex*srcs
def outerErrorQ(r:ℕ):ℚ:=
 let c:=rowC r;let d:=rowD r;let μ:=muQ r;let W:ℚ:=(wnum[r]!:ℚ)/dex
 let cc:ℚ:=(income c d muls[r]!:ℚ)/(ss*mux)
 ep*(1+absR μ+W+cc)+((1+absR μ)*42/10^8+W*421/10^9+70/10^12)*(295/100)*ext
def anchorBudgetQ(r:ℕ):ℚ:=
 let c:=rowC r;let d:=rowD r;let μ:=muQ r
 (absR (wes c d-μ*wes 1 0)+absR (wes c (503-d)-μ*wes 1 503)+(2+2*absR μ)*ea)*amp
def rowBudgetQ(r:ℕ)(z:Low):ℚ:=
 outerErrorQ r+(z.mot:ℚ)/rowScale+(1+absR (muQ r))*eB+anchorBudgetQ r
def rangeNearQ(r:ℕ):ℚ×ℚ:=rangeB (rowC r) (rowD r)
theorem valid_near {r z s} (h:nearOKwith r z s=true):
 (wnum[r]!:ℚ)/dex≤60 ∧ (
 (r=58 ∧ (rangeNearQ r).1=0 ∧ (rangeNearQ r).2=0) ∨
 ((rangeNearQ r).1<nearBaseQ r s+(z.lo:ℚ)/rowScale+min (muQ r*targetLo) (muQ r*targetHi)-rowBudgetQ r z ∧
 nearBaseQ r s+(z.hi:ℚ)/rowScale+max (muQ r*targetLo) (muQ r*targetHi)+rowBudgetQ r z<(rangeNearQ r).2)):=
 of_decide_eq_true h
theorem rowScale_pos:(0:ℝ)<(rowScale:ℝ):=by norm_num [rowScale,mux,dex,srcs]
/-- Rational inward validations act on real signed coordinates, including either
pole label. The two target channels remain a coupled port: one cannot independently
choose the data in the sign of each coefficient. At a collapsed port, exact
compatibility is required rather than demanding a strictly interior singleton. -/
theorem accepted_near {r z s}(h:nearOKwith r z s=true){x port:ℝ}
 (collapsed:r=58→x=0)
 (lo:(nearBaseQ r s:ℝ)+(z.lo:ℝ)/(rowScale:ℝ)-(rowBudgetQ r z:ℝ)≤x-(muQ r:ℝ)*port)
 (hi:x-(muQ r:ℝ)*port≤(nearBaseQ r s:ℝ)+(z.hi:ℝ)/(rowScale:ℝ)+(rowBudgetQ r z:ℝ))
 (ports:(targetLo:ℝ)≤port ∧ port≤(targetHi:ℝ)):
 (r=58 ∧ x=0 ∧ (rangeNearQ r).1=0 ∧ (rangeNearQ r).2=0) ∨
 (((rangeNearQ r).1:ℝ)<x ∧ x<((rangeNearQ r).2:ℝ)):=by
 rcases (valid_near h).2 with H|H
 · exact Or.inl ⟨H.1,collapsed H.1,H.2⟩
 · right
   have low:((rangeNearQ r).1:ℝ)<(nearBaseQ r s:ℝ)+(z.lo:ℝ)/(rowScale:ℝ)+min ((muQ r:ℝ)*targetLo) ((muQ r:ℝ)*targetHi)-(rowBudgetQ r z:ℝ):=by exact_mod_cast H.1
   have high:(nearBaseQ r s:ℝ)+(z.hi:ℝ)/(rowScale:ℝ)+max ((muQ r:ℝ)*targetLo) ((muQ r:ℝ)*targetHi)+(rowBudgetQ r z:ℝ)<((rangeNearQ r).2:ℝ):=by exact_mod_cast H.2
   by_cases t:0≤(muQ r:ℝ)
   · have a:=mul_le_mul_of_nonneg_left ports.1 t
     have b:=mul_le_mul_of_nonneg_left ports.2 t
     have c:=min_le_left ((muQ r:ℝ)*targetLo) ((muQ r:ℝ)*targetHi)
     have d:=le_max_right ((muQ r:ℝ)*targetLo) ((muQ r:ℝ)*targetHi)
     constructor <;>linarith only[a,b,c,d,low,high,lo,hi]
   · have a:=mul_le_mul_of_nonpos_left ports.1 (le_of_not_ge t)
     have b:=mul_le_mul_of_nonpos_left ports.2 (le_of_not_ge t)
     have c:=min_le_right ((muQ r:ℝ)*targetLo) ((muQ r:ℝ)*targetHi)
     have d:=le_max_left ((muQ r:ℝ)*targetLo) ((muQ r:ℝ)*targetHi)
     constructor <;>linarith only[a,b,c,d,low,high,lo,hi]
def farBudgetQ(c j:ℕ):ℚ:=absR (bas c j)+eB+farLimit c+ep+(295/100)*ext*rr c+
 amp*(absR (wes c j)+absR (wes c (503-j))+2*ea)
theorem accepted_far (c:Fin 2)(j:Fin 504)(jl:58≤j.val)(jr:j.val≤445){x:ℝ}
 (b:|x|≤(farBudgetQ c.val j.val:ℝ)):
 ((rangeB c.val (min j.val (min (503-j.val) 125))).1:ℝ)<x ∧
 x<((rangeB c.val (min j.val (min (503-j.val) 125))).2:ℝ):=by
 have h:=all_LightAll (⟨j.val-58,by omega⟩:Fin 388) c
 rw[show 58+(⟨j.val-58,by omega⟩:Fin 388).val=j.val by dsimp;omega] at h
 let p:=rangeB c.val (min j.val (min (503-j.val) 125))
 have n:p.1< -farBudgetQ c.val j.val ∧ farBudgetQ c.val j.val<p.2:=of_decide_eq_true h
 have a:(p.1:ℝ)< -(farBudgetQ c.val j.val:ℝ):=by exact_mod_cast n.1
 have q:(farBudgetQ c.val j.val:ℝ)<(p.2:ℝ):=by exact_mod_cast n.2
 exact ⟨a.trans_le (abs_le.mp b).1,((abs_le.mp b).2).trans_lt q⟩
#print axioms accepted_near
#print axioms accepted_far
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
