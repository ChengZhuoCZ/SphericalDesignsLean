import SphericalDesigns.LatitudeRetainedDFT
import SphericalDesigns.LatitudeExteriorDecay
import SphericalDesigns.LatitudeMassKernel
namespace SphericalDesigns.Construction.Latitude.Kernel.Operator
open Real Complex Set Finset Filter MeasureTheory
noncomputable section
set_option maxHeartbeats 1600000
local instance pos1:Fact (0<(1:ℝ)):=⟨zero_lt_one⟩
def blendF (f:ℝ→ℂ)(x:ℝ):ℂ:=(blend x:ℂ)*f x+((1-blend x:ℝ):ℂ)*f (x+1)
lemma continuousF {f:ℝ→ℂ}(hf:Continuous f):Continuous (blendF f):=by
  have b:=blend_smooth.continuous
  exact ((Complex.continuous_ofReal.comp b).mul hf).add ((Complex.continuous_ofReal.comp (continuous_const.sub b)).mul (hf.comp (continuous_id.add continuous_const)))
lemma ends (f:ℝ→ℂ):blendF f (-(1/2))=blendF f (-(1/2)+1):=by
  simp only[blendF,blend_low (x:=-(1/2)) (by norm_num),blend_high (x:=-(1/2)+1) (by norm_num)];norm_num
def period (f:ℝ→ℂ)(hf:Continuous f):C(AddCircle (1:ℝ),ℂ):=
  ⟨AddCircle.liftIoc 1 (-(1/2)) (blendF f), AddCircle.liftIoc_continuous (ends f) (continuousF hf).continuousOn⟩
lemma period_on {f:ℝ→ℂ}(hf:Continuous f){x:ℝ}(hx:x∈Icc (-(1/2):ℝ) (1/2)):
   period f hf (x:AddCircle (1:ℝ))=blendF f x:=by
  by_cases h:x= -(1/2)
  · subst x;rw[←AddCircle.coe_add_period 1 (-(1/2):ℝ),ends f];exact AddCircle.liftIoc_coe_apply (f:=blendF f) (p:=(1:ℝ)) (a:=-(1/2)) (by constructor <;>norm_num)
  · exact AddCircle.liftIoc_coe_apply (f:=blendF f) (p:=(1:ℝ)) (a:=-(1/2)) ⟨lt_of_le_of_ne hx.1 (Ne.symm h),by linarith[hx.2]⟩
def coeff (f:ℝ→ℂ)(l:ℤ):ℂ:=coef l (-(1/2)) (1/2) (blendF f)
lemma fourier (f:ℝ→ℂ)(hf:Continuous f)(k:ℤ):fourierCoeff (period f hf) k=coeff f (-k):=by
  rw[fourierCoeff_eq_intervalIntegral _ _ (-(1/2):ℝ),show -(1/2:ℝ)+1=1/2 by norm_num,one_div_one,one_smul]
  apply intervalIntegral.integral_congr;intro x hx;rw[Set.uIcc_of_le (by norm_num : (-(1/2):ℝ)≤1/2)] at hx
  change _root_.fourier (-k) (x:AddCircle (1:ℝ))*period f hf (x:AddCircle (1:ℝ))=blendF f x*phase (-k) x
  rw[period_on hf hx,fourier_coe_apply,mul_comm];congr 1;unfold phase freq;congr 1;push_cast;ring
lemma piece0 (f:Jets)(i:Fin 3){x:ℝ}(h:x∈Icc (knots i).1 (knots i).2):pieces f 0 i x=blendF (f 0) x:=by
  unfold blendF;fin_cases i
  · change f 0 (x+1)=_;rw[blend_low h.2];norm_num
  · change shiftJ _ 0 x + prodJet _ _ 0 x=_
    rw[zero_prod];unfold diffJ shiftJ wJ;rw[w_blend h];push_cast;ring
  · change f 0 x=_;rw[blend_high h.1];norm_num
theorem glued_coeff {f:Jets}(hf:chain f)(l:ℤ):coeff (f 0) l=combined l (pieces f 0):=by
  let G:=fun x=>blendF (f 0) x*phase l x
  have one(i:Fin 3):(∫x in (knots i).1..(knots i).2,G x)=coef l (knots i).1 (knots i).2 (pieces f 0 i):=by
    apply intervalIntegral.integral_congr;intro x hx
    rw[uIcc_of_le (show (knots i).1≤(knots i).2 by fin_cases i <;>norm_num[knots])] at hx
    exact congrArg (·*phase l x) (piece0 f i hx).symm
  have hg:Continuous G:=(continuousF (cont_jet hf 0)).mul (phase_cont l)
  change (∫x in (-(1/2):ℝ)..1/2,G x)=_
  rw[←intervalIntegral.integral_add_adjacent_intervals (hg.intervalIntegrable (-(1/2)) (1/20)) (hg.intervalIntegrable (1/20) (1/2)),
    ←intervalIntegral.integral_add_adjacent_intervals (hg.intervalIntegrable (-(1/2)) (-(1/20))) (hg.intervalIntegrable (-(1/20)) (1/20))]
  exact congrArg₂ (·+·) (congrArg₂ (·+·) (one 0) (one 1)) (one 2)
def sample (f:ℝ→ℂ)(hf:Continuous f)(D:ℕ)(k:ℤ):ℂ:=(D:ℂ)⁻¹*∑j∈range D,period f hf ((j/D:ℝ):AddCircle (1:ℝ))*(root D^(-k))^j
lemma absolute {c:ℤ→ℂ}{M:ℝ}(strong:∀l:ℤ,l≠0→‖c l‖≤M/|(l:ℝ)|^12):Summable (fun l=>‖c l‖):=by
  apply Summable.of_norm_bounded_eventually ((Real.summable_one_div_int_pow.mpr (by decide:1<12)).mul_left M)
  filter_upwards [show ∀ᶠ l:ℤ in cofinite,l≠0 from (Set.finite_singleton 0).compl_mem_cofinite] with l hl
  simpa only[Real.norm_of_nonneg (norm_nonneg _),mul_one_div,Even.pow_abs (by decide:Even 12)] using strong l hl
theorem exact_alias {f:ℝ→ℂ}(hf:Continuous f)(ha:Summable (fun k=>‖coeff f k‖))(D:ℕ)(dp:0<D)(k:ℤ):
    HasSum (fun j:ℤ=>if (D:ℤ)∣(j-k) then coeff f (-j) else 0) (sample f hf D k):=by
  apply sampled_coefficients D dp (root D) (Complex.isPrimitiveRoot_exp D dp.ne')
  intro j _
  have summ:Summable (fourierCoeff (period f hf)):=(ha.of_norm.comp_injective (neg_injective (G:=ℤ))).congr (fun n=>(fourier f hf n).symm)
  have eq:=has_pointwise_sum_fourier_series_of_summable summ ((((j:ℝ)/(D:ℝ)):ℝ):AddCircle (1:ℝ))
  convert eq using 1;funext n;rw[fourier,fourier_coe_apply,smul_eq_mul,←phase_samples];congr 1;unfold phase freq;congr 1;push_cast;ring
theorem cutoff {f:ℝ→ℂ}(hf:Continuous f){M B:ℝ}(decay:∀l:ℤ,l≠0→‖coeff f l‖≤M/|(l:ℝ)|^12)
   (x:ℤ→ℂ)(hx:∀k,‖x k‖≤B):
   ‖(∑'k:ℤ,coeff f k*x k)-∑k∈retained 125,sample f hf 1024 (-k)*x k‖≤
   (2*M/(11*124^11)+2*M/(11*511^11))*B:=by
  have p:0≤M:=by simpa using (norm_nonneg _).trans (decay 1 (by decide))
  have bp:0≤B:=(norm_nonneg _).trans (hx 0)
  have h:=absolute decay
  have fold:=fold_error (c:=coeff f) (center:=canonical) (retained 512) 511 h (fun r hr=>canonical_fix hr)
    (fun _ _ _ hr ne=>canonical_remote hr ne) (fun r=>sample f hf 1024 (-r)) (fun r hr=>by
      have u:=((Equiv.neg ℤ).hasSum_iff).mpr (exact_alias hf h 1024 (by decide) (-r))
      apply u.congr_fun;intro k;change _=if (1024:ℤ)∣(-k- -r) then coeff f (- -k) else 0
      simp only[neg_neg,canonical_alias hr,show -k- -r=-(k-r) by ring,dvd_neg])
  have fa:=far_sum h 124 (by decide) p decay
  have aliasb:=fold.trans (far_sum h 511 (by decide) p decay).2
  have incl:retained 125 ⊆ retained 512:=by intro k m;have:=Finset.mem_Ico.mp m;apply Finset.mem_Ico.mpr;constructor <;>omega
  have cut:∀k:ℤ,k∉retained 125→124 < |k|:=by intro k m;by_contra! z;have u:=abs_le.mp z;exact m (Finset.mem_Ico.mpr ⟨by omega,by omega⟩)
  exact (truncate_general (retained 125) 124 cut hx h fa.1).trans
    (mul_le_mul_of_nonneg_right (add_le_add fa.2 ((sum_le_sum_of_subset_of_nonneg incl (fun _ _ _=>norm_nonneg _)).trans aliasb)) bp)
def tailM (A d:ℝ):ℝ:=A*shapeR d/(2*Real.pi)^12
theorem from_jets {f:Jets}(hf:chain f){A d B:ℝ}(pa:0≤A)(pd:0≤d)
   (bounds:∀{x:ℝ}, -(1/20)≤x→x≤1+1/20→∀j:ℕ,‖f j x‖≤A*d^j)(x:ℤ→ℂ)(hx:∀k,‖x k‖≤B):
   ‖(∑'k:ℤ,coeff (f 0) k*x k)-∑k∈retained 125,sample (f 0) (cont_jet hf 0) 1024 (-k)*x k‖≤
   (2*tailM A d/(11*124^11)+2*tailM A d/(11*511^11))*B:=by
  apply cutoff (M:=tailM A d) _ _ x hx;intro k nk
  rw[glued_coeff hf]; have z:=general_decay hf pa pd bounds nk
  exact z.trans_eq (by unfold tailM;rw[mul_pow];ring)
end
end SphericalDesigns.Construction.Latitude.Kernel.Operator
