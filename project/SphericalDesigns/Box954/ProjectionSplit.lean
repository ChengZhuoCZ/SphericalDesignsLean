import SphericalDesigns.Box954.MiddleReadout
import SphericalDesigns.Box954.MiddleCost
import SphericalDesigns.SourceSolve954.FullBaseline
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Real Complex Kernel.Characteristic.Direct954 SourceSolve Full
noncomputable section
set_option maxHeartbeats 1100000
set_option maxRecDepth 65536
lemma pick_real(s:Bool)(u:Node→ℝ)(j:Fin 183):
 pickExt s u j=(outsideInput s u j.val:ℂ):=by unfold outsideInput pickExt;rw[dif_pos (by omega)]
lemma source_at_north(s:Bool)(u:Node→ℝ)(j:ℕ)(hj:j<125):
 outsideInput s u j=u (.inl (northIx s j hj)):=by
 unfold outsideInput;rw[dif_pos (by omega)]
 simp only[given,dif_pos hj,sgn,one_mul,northIx]
lemma integer_pair(r:Fin 116)(s:Bool)(j:ℕ):
 wReal r s j=mux*under (decide (r.val<58)) s (((r.val%58:ℕ):ℤ)-(j:ℤ))-
 muls[r.val]!*under false s (-(j:ℤ)):=by
 have c: rowC r.val=classIx (decide (r.val<58)):=by simp[classIx,rowC]
 unfold wReal rowD;rw[c,FastDual.actual_dictionary];rw[show (1:ℕ)=classIx false by rfl,FastDual.actual_dictionary]
lemma cut_weights (r:Fin 116)(s:Bool)(j:ℕ)(b:rowD r.val+125<j):wReal r s j=0:=by
 have k:¬(-(125:ℤ)≤(rowD r.val:ℤ)-j ∧ (rowD r.val:ℤ)-j<125):=by omega
 have l:¬(-(125:ℤ)≤-(j:ℤ) ∧ -(j:ℤ)<125):=by omega
 simp only[wReal,cfun,k,l,↓reduceIte,mul_zero,sub_zero]
def nearFull(r:Fin 116)(u:Node→ℝ):ℝ:=
 (∑j∈range 183,((wReal r true j:ℝ)*outsideInput true u j+(wReal r false j:ℝ)*outsideInput false u j))/(ss*mux:ℝ)
lemma front_cols(r:Fin 116)(u:Node→ℝ):
 rowCL (sr (decide (r.val<58)) (rowD r.val) muls[r.val]!) u=
 (∑j∈range 125,((wReal r true j:ℝ)*outsideInput true u j+(wReal r false j:ℝ)*outsideInput false u j))/(ss*mux:ℝ):=by
 let st:=fun i:ℕ=> (adjSeed (decide (r.val<58)) (rowD r.val) muls[r.val]! i:ℝ)/(2^20*2^48)*
    u (.inl ⟨i%250,Nat.mod_lt _ (by decide)⟩)
 have tag:rowCL (sr (decide (r.val<58)) (rowD r.val) muls[r.val]!) u=∑i:Fin 250,st i.val:=by
   rw[rowCL_eval];apply sum_congr rfl;intro i _
   have same:(⟨i.val%250,Nat.mod_lt _ (by decide)⟩:I250)=i:=Fin.ext (Nat.mod_eq_of_lt i.isLt)
   unfold st sr;rw[same]
 rw[tag,Fin.sum_univ_eq_sum_range st,show (250:ℕ)=125+125 by decide,sum_range_add,←sum_add_distrib,Finset.sum_div]
 apply sum_congr rfl;intro j hj;have h:=mem_range.mp hj
 have h2:¬125+j<125:=by omega
 have a1:(⟨j%250,Nat.mod_lt _ (by decide)⟩:I250)=northIx true j h:=by apply Fin.ext;simp[northIx];omega
 have a2:(⟨(125+j)%250,Nat.mod_lt _ (by decide)⟩:I250)=northIx false j h:=by apply Fin.ext;simp[northIx];omega
 simp only[st,adjSeed,sel,a1,a2,source_at_north _ _ _ h,integer_pair,if_pos h,
  show decide (j<125)=true from decide_eq_true h,show decide (125+j<125)=false from decide_eq_false h2,
  show j%125=j by omega,show (125+j)%125=j by omega]
 unfold rowD;push_cast;norm_num only[mux,ss,Int.cast_pow,Int.cast_ofNat];ring
lemma projected_middle(r:Fin 116)(u:Node→ℝ):
 nearFull r u=rowCL (sr (decide (r.val<58)) (rowD r.val) muls[r.val]!) u+middleAction r u:=by
 let f:=fun j:ℕ=>(wReal r true j:ℝ)*outsideInput true u j+(wReal r false j:ℝ)*outsideInput false u j
 have extra:(∑i∈range (rowD r.val+1),f (125+i))=∑i∈range 58,f (125+i):=by
   apply sum_subset (range_mono (by unfold rowD;omega))
   intro i _ hi;have h:rowD r.val+125<125+i:=by have hn:=mt mem_range.mpr hi;omega
   simp[f,cut_weights r _ _ h]
 unfold nearFull;rw[show (183:ℕ)=125+58 by decide,sum_range_add,add_div,front_cols]
 unfold middleAction;congr 1;change (∑i∈range 58,f (125+i))/_=_
 rw[←extra];congr 1;apply sum_congr rfl;intro i _;simp only[f,Nat.add_comm 125 i]
def channelRow (c s:Bool)(d:Fin 58)(u:Node→ℝ):ℝ:=
 ∑j∈range 183,(under c s ((d.val:ℤ)-(j:ℤ)):ℝ)*outsideInput s u j
lemma true_channel (c s:Bool)(d:Fin 58)(u:Node→ℝ):
 (finiteAct c s (liftInput d.val u s)).re=channelRow c s d u/2^48:=by
 have e:(finiteAct c s (liftInput d.val u s))=((channelRow c s d u/2^48:ℝ):ℂ):=by
   rw[profile_linear];unfold channelRow;push_cast;congr 1
 rw[e,Complex.ofReal_re]
lemma whole_formula(r:Fin 116)(u:Node→ℝ):
 (wholeBody (decide (r.val<58)) (rowD r.val:ℤ) u).re-
 (muQ r.val:ℝ)*(wholeBody false 0 u).re=nearFull r u:=by
 let d:Fin 58:=⟨rowD r.val,Nat.mod_lt _ (by decide)⟩
 let z:Fin 58:=0
 have cz:(0:ℤ)=((z.val:ℕ):ℤ):=rfl
 have cd:(rowD r.val:ℤ)=(d.val:ℤ):=rfl
 unfold wholeBody;rw[Complex.add_re,Complex.add_re,cd,cz]
 simp only[true_channel,channelRow,muQ,nearFull]
 push_cast;norm_num only[ss,mux,Int.cast_pow,Int.cast_ofNat,Rat.cast_div,Rat.cast_intCast]
 let G:=fun (c s:Bool)(i:ℕ)(j:ℕ)=>(under c s ((i:ℤ)-(j:ℤ)):ℝ)*outsideInput s u j
 have one(j:ℕ):
  (wReal r true j:ℝ)*outsideInput true u j+(wReal r false j:ℝ)*outsideInput false u j =
  2^20*(G (decide (r.val<58)) true d.val j+G (decide (r.val<58)) false d.val j)-
   (muls[r.val]!:ℝ)*(G false true z.val j+G false false z.val j):=by
    simp only[integer_pair,G,Int.cast_mul,Int.cast_sub,show d.val=r.val%58 by rfl,show z.val=0 by rfl,Int.ofNat_zero,zero_sub,mux,Int.cast_pow,Int.cast_ofNat]
    ring
 simp_rw[one];rw[sum_sub_distrib,←mul_sum,←mul_sum,sum_add_distrib,sum_add_distrib];dsimp only [G];ring
#print axioms whole_formula
#print axioms projected_middle
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
