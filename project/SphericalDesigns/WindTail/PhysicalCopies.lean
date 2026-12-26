import SphericalDesigns.WindTail.OmittedCopies
namespace SphericalDesigns.Construction.Window
open Real MeasureTheory Set Finset PolarSampling
noncomputable section
set_option maxHeartbeats 500000
attribute [local fun_prop] K_continuous
lemma weight_two_edges {L u:ℝ}(l:0<L)(left:0≤u)(right:u≤π*L):weight L u≤u ∧ weight L u≤π*L-u:=by
 have le(v:ℝ)(hv:0≤v):weight L v≤v:=by
   unfold weight
   have s:=Real.sin_le (div_nonneg hv l.le)
   have a:=mul_le_mul_of_nonneg_left s l.le
   convert a using 1;field_simp
 refine ⟨le u left,?_⟩
 have s:=le (π*L-u) (sub_nonneg.mpr right)
 have eq:weight L (π*L-u)=weight L u:=by
   unfold weight;rw[show (π*L-u)/L=π-u/L by field_simp];rw[sin_pi_sub]
 rwa[eq] at s
lemma window_of_omitted {L b T X:ℝ}(l:0<L)(hb:0≤b)(width:b≤π*L-b)(t:0≤T)
 (skipped:X≤b-T ∨ π*L-b+T≤X):
 weightedWindow L b X ≤ ∫u in Ioc (b-X) (π*L-b-X),tailCost b u:=by
 let f:=fun z=>weight L z*(K (X-z))^2
 have sh:=intervalIntegral.integral_comp_add_right (a:=b-X) (b:=π*L-b-X) f X
 simp only[sub_add_cancel] at sh
 change (∫z in b..π*L-b,f z)≤_
 rw[←sh,←intervalIntegral.integral_of_le (sub_le_sub_right width X)]
 have cc:Continuous f:=by dsimp[f,weight];fun_prop (disch:=positivity)
 apply intervalIntegral.integral_mono_on (sub_le_sub_right width X) ((cc.comp (continuous_id.add continuous_const)).intervalIntegrable ..)
   (Continuous.intervalIntegrable (by unfold tailCost;exact (continuous_const.add continuous_abs).mul (K_continuous.pow 2)) ..)
 intro u hu
 have H:=weight_two_edges l (u:=u+X) (by linarith only[hu.1,hb]) (by linarith only[hu.2,hb])
 dsimp[f,tailCost];rw[show X-(u+X)=-u by ring,K_even];apply mul_le_mul_of_nonneg_right _ (sq_nonneg _)
 rcases skipped with h|h
 · linarith only[H.1,h,t,le_abs_self u]
 · linarith only[H.2,h,t,neg_le_abs u]
theorem finite_omitted_shifts {L b T:ℝ}(l:0<L)(hb:0≤b)(width:b≤π*L-b)(hT:2*π<speed*T)
 (y:ℝ)(s:Finset ℤ)(skipped:∀j∈s, y+2*π*L*j≤b-T ∨ π*L-b+T≤y+2*π*L*j):
 (∑j∈s,weightedWindow L b (y+2*π*L*j))≤b*upperTail π 0 T+upperTail π 1 T:=by
 let X:=fun (j:ℤ)=> y+2*π*L*j
 let V:=fun (j:s)=>Ioc (b-X j) (π*L-b-X j)
 have tp:0<T:=by unfold speed at hT;linarith[pi_pos]
 have per:0<π*L:=mul_pos pi_pos l
 have aa (i j:s)(h:i.val<j.val):Disjoint (V i) (V j):=by
   apply Set.disjoint_left.mpr;intro u hu hv
   have sep:(i.val:ℝ)+1≤(j.val:ℝ):=by exact_mod_cast (show i.val+1≤j.val by omega)
   have g:=mul_le_mul_of_nonneg_left sep (show 0≤2*π*L by positivity)
   change b-(y+2*π*L*(i.val:ℝ))<u ∧ _ at hu
   change _ ∧ u≤π*L-b-(y+2*π*L*(j.val:ℝ)) at hv
   linarith only[g,hu.1,hv.2,hb,per]
 have dis:Pairwise (Function.onFun Disjoint V):=by
   intro i j h;rcases lt_or_gt_of_ne (Subtype.val_injective.ne h) with h|h
   · exact aa _ _ h
   · exact (aa _ _ h).symm
 have out(i:s):V i⊆Ici T∪Iic (-T):=by
   intro u hu
   change b-X i<u ∧ u≤π*L-b-X i at hu
   rcases skipped i i.property with h|h
   · change X i≤_ at h;exact Or.inl (by change T≤u;linarith only[hu.1,h])
   · change _≤X i at h;exact Or.inr (by change u≤ -T;linarith only[hu.2,h])
 have G:=omitted_copy_cost hT hb (univ:Finset (↥s)) V (fun _=>measurableSet_Ioc) dis out
 rw[←Finset.sum_attach s (fun j=>weightedWindow L b (X j))]
 refine (Finset.sum_le_sum (fun (i:↥s) _=>window_of_omitted l hb width tp.le (skipped i i.property))).trans ?_
 exact G
#print axioms finite_omitted_shifts
end
end SphericalDesigns.Construction.Window
