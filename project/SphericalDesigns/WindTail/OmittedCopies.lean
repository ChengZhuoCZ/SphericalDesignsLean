import SphericalDesigns.IntegratedWindowUpper
namespace SphericalDesigns.Construction.Window
open Real MeasureTheory Set Finset PolarSampling
noncomputable section
set_option maxHeartbeats 420000
def tailCost (b u:ℝ):ℝ:=(b+|u|)*(K u)^2
lemma tail_cost_nonneg {b:ℝ}(hb:0≤b)(u:ℝ):0≤tailCost b u:=by unfold tailCost;positivity
lemma integral_tail {T:ℝ}(hT:2*π<speed*T)(b:ℝ)(hb:0≤b):
 let S:=Ici T ∪ Iic (-T)
 IntegrableOn (tailCost b) S ∧ (∫u in S,tailCost b u)≤b*upperTail π 0 T+upperTail π 1 T:=by
 intro S
 have t:0<T:=by unfold speed at hT;linarith [pi_pos]
 have i0:IntegrableOn (fun u:ℝ=>(K u)^2) (Ioi T):=window_K_integrable.integrableOn
 have i1:IntegrableOn (fun u:ℝ=>u*(K u)^2) (Ioi T):=by simpa using (moments_one_side 1 (by decide) hT).1
 have e(u:ℝ)(hu:u∈Ioi T):tailCost b u=b*(K u)^2+u*(K u)^2:=by rw[tailCost,abs_of_pos (t.trans hu)];ring
 have ii:IntegrableOn (fun u:ℝ=>b*(K u)^2+u*(K u)^2) (Ioi T):=(i0.const_mul b).add i1
 have p:IntegrableOn (tailCost b) (Ioi T):=ii.congr_fun (fun u hu=>(e u hu).symm) measurableSet_Ioi
 have ip:IntegrableOn (tailCost b) (Ici T):=Iff.mpr integrableOn_Ici_iff_integrableOn_Ioi p
 have ev(u:ℝ):tailCost b (-u)=tailCost b u:=by simp[tailCost,K_even]
 have im:IntegrableOn (tailCost b) (Iic (-T)):=by
   rw[←Measure.map_neg_eq_self (volume:Measure ℝ)]
   let m:MeasurableEmbedding (fun x:ℝ=> -x):=(Homeomorph.neg ℝ).measurableEmbedding
   rw[m.integrableOn_map_iff];simpa only[Function.comp_def,ev,neg_preimage,neg_Iic,neg_neg] using ip
 have u:(∫v in Ioi T,tailCost b v)=b*(∫v in Ioi T,(K v)^2)+(∫v in Ioi T,v*(K v)^2):=by
   rw[setIntegral_congr_fun measurableSet_Ioi e,integral_add (i0.const_mul b) i1,integral_const_mul]
 have a0:= (moments_one_side 0 (by decide) hT).2
 have a1:= (moments_one_side 1 (by decide) hT).2
 simp only[pow_zero,one_mul,pow_one] at a0 a1
 have ref: (∫v in Iic (-T),tailCost b v)=∫v in Ioi T,tailCost b v:=by
   simpa only[ev,neg_neg] using integral_comp_neg_Iic (-T) (tailCost b)
 refine ⟨integrableOn_union.mpr ⟨ip,im⟩,?_⟩
 have dis:Disjoint (Ici T) (Iic (-T)):=Set.disjoint_left.mpr (fun x hx h=>by have l:T≤x:=hx;have r:x≤ -T:=h;linarith)
 dsimp only[S];rw[setIntegral_union dis measurableSet_Iic ip im,integral_Ici_eq_integral_Ioi,ref,u]
 linarith only[mul_le_mul_of_nonneg_left a0 hb,a1]
/-- A period translates a fixed integration interval. No factor for the
number of omitted copies: shifted argument ranges are pairwise disjoint. -/
lemma omitted_copy_cost {T b:ℝ}(hT:2*π<speed*T)(hb:0≤b){ι:Type*}[DecidableEq ι](s:Finset ι)
 (V:ι→Set ℝ)(meas:∀i,MeasurableSet (V i))(dis:Pairwise (Function.onFun Disjoint V))
 (outside:∀i,V i⊆Ici T∪Iic (-T)):
 (∑i∈s,∫v in V i,tailCost b v)≤b*upperTail π 0 T+upperTail π 1 T:=by
 have H:=integral_tail hT b hb
 rw[←integral_biUnion_finset s (fun i _=>meas i) (fun i _ j _ ne=>dis ne) (fun i _=>H.1.mono_set (outside i))]
 exact (setIntegral_mono_set H.1 (Filter.Eventually.of_forall (fun x=>tail_cost_nonneg hb x))
   (Filter.Eventually.of_forall (fun x hx=>by obtain ⟨i,vi⟩:=mem_iUnion.mp hx;obtain ⟨_,hh⟩:=mem_iUnion.mp vi;exact outside i hh))).trans H.2
#print axioms omitted_copy_cost
end
end SphericalDesigns.Construction.Window
