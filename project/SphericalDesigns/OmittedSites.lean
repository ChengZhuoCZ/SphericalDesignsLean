import SphericalDesigns.IntegratedWindowUpper
namespace SphericalDesigns.Construction.Window
open Real Set MeasureTheory Finset PolarSampling
noncomputable section
attribute [local fun_prop] K_continuous
private def extRegion (T:ℝ):Set ℝ:=Iic (-T) ∪ Ici T
private def envelope (b:ℝ)(u:ℝ):ℝ:=(b+|u|)*(K u)^2
private lemma env_pos {b:ℝ}(hb:0≤b)(x:ℝ):0≤envelope b x:=mul_nonneg (add_nonneg hb (abs_nonneg _)) (sq_nonneg _)
private lemma env_even (b u:ℝ):envelope b (-u)=envelope b u:=by simp[envelope,K_even]
private lemma tail_envelope {b T:ℝ}(hb:0≤b)(hv:2*π<speed*T):
    IntegrableOn (envelope b) (extRegion T) ∧
      (∫u in extRegion T,envelope b u)≤b*upperTail π 0 T+upperTail π 1 T:=by
  have tp:0<T:=by unfold speed at hv;linarith[pi_pos]
  have a:=moments_one_side 0 (by decide) hv
  have c:=moments_one_side 1 (by decide) hv
  simp only[pow_zero,one_mul] at a;simp only[pow_one] at c
  have eq (x:ℝ)(hx:x∈Ioi T): b*(K x)^2+x*(K x)^2=envelope b x:=by
    rw[envelope,abs_of_pos (tp.trans hx)];ring
  have h0:IntegrableOn (fun x:ℝ=>b*(K x)^2+x*(K x)^2) (Ioi T):=(a.1.const_mul b).add c.1
  have h:IntegrableOn (envelope b) (Ioi T):=h0.congr_fun eq measurableSet_Ioi
  have hc:IntegrableOn (envelope b) (Ici T):=(integrableOn_Ici_iff_integrableOn_Ioi (by finiteness)).2 h
  have he:(fun x:ℝ=>envelope b (-x))=envelope b:=funext (env_even b)
  have hneg:IntegrableOn (envelope b) (Iic (-T)):=by
    apply (integrableOn_Iic_iff_integrableOn_Iio (by finiteness)).2
    have z:IntegrableOn (envelope b) (Ioi (-(-T))):=by simpa using h
    simpa only[he] using z.comp_neg_Iio
  constructor
  · exact hneg.union hc
  · rw[extRegion,setIntegral_union (by apply Set.disjoint_left.2;intro x hh hk;change x≤ -T at hh;change T≤x at hk;linarith)
        measurableSet_Ici hneg hc,integral_Ici_eq_integral_Ioi]
    have n:=integral_comp_neg_Iic (-T) (envelope b)
    simp only[he,neg_neg] at n;rw[n,←two_mul]
    have v:(∫u in Ioi T,envelope b u)=∫u in Ioi T,b*(K u)^2+u*(K u)^2:=
      setIntegral_congr_fun measurableSet_Ioi (fun x hx=>(eq x hx).symm)
    rw[v,integral_add (a.1.const_mul b) c.1,integral_const_mul]
    linarith only[mul_le_mul_of_nonneg_left a.2 hb,c.2]

/-- All omitted period copies of one site share one tail budget. Input sites
may be on opposite sides of the integration interval; their translated
integration intervals must have disjoint interiors. -/
theorem finite_omitted_windows {ι:Type*}(s:Finset ι)(loc:ι→ℝ){L b T:ℝ}
    (lp:0<L)(hb:0≤b)(ord:b≤π*L-b)(hv:2*π<speed*T)
    (outside:∀j∈s,loc j+T≤b ∨ π*L-b+T≤loc j)
    (dis:∀i∈s,∀j∈s,i≠j→π*L-2*b≤|loc i-loc j|):
    (∑j∈s,weightedWindow L b (loc j))≤b*upperTail π 0 T+upperTail π 1 T:=by
  let P:=π*L
  let dom:=fun j:ι=>Ioc (b-loc j) (P-b-loc j)
  have tp:0<T:=by unfold speed at hv;linarith[pi_pos]
  have sub (j:ι)(hj:j∈s):dom j⊆extRegion T:=by
    intro u hu;change u≤ -T ∨ T≤u
    have hu':b-loc j<u ∧ u≤P-b-loc j:=hu
    rcases outside j hj with a|a
    · right;linarith[hu'.1]
    · left;change P-b+T≤_ at a;linarith[hu'.2]
  have pair:Set.Pairwise (s:Set ι) (fun i j=>Disjoint (dom i) (dom j)):=by
    intro i hi j hj ne
    apply Set.disjoint_left.2;intro u h1 h2
    have a:b-loc i<u ∧ u≤P-b-loc i:=h1
    have c:b-loc j<u ∧ u≤P-b-loc j:=h2
    have e:P-2*b≤|loc i-loc j|:=dis i hi j hj ne
    rcases le_total (loc i) (loc j) with h|h
    · rw[abs_of_nonpos (sub_nonpos.mpr h)] at e;linarith[a.1,c.2]
    · rw[abs_of_nonneg (sub_nonneg.mpr h)] at e;linarith[a.2,c.1]
  have hz (z:ℝ)(lo:0≤z)(hi:z≤P):weight L z≤z ∧ weight L z≤P-z:=by
    have e:L*(z/L)=z:=by field_simp
    have v:=mul_le_mul_of_nonneg_left (Real.sin_le (div_nonneg lo lp.le)) lp.le
    have hz':0≤π-z/L:=by rw[le_sub_comm,sub_zero];exact (div_le_iff₀ lp).2 hi
    have w:=mul_le_mul_of_nonneg_left (Real.sin_le hz') lp.le
    rw[sin_pi_sub] at w
    dsimp[weight,P] at *;constructor <;> linarith
  have each (j:ι)(hj:j∈s):weightedWindow L b (loc j)≤∫u in dom j,envelope b u:=by
    let F:=fun z:ℝ=>weight L z*(K (loc j-z))^2
    have e:=intervalIntegral.integral_comp_add_right (a:=b-loc j) (b:=P-b-loc j) F (loc j)
    rw[sub_add_cancel,sub_add_cancel] at e
    change (∫z in b..P-b,F z)≤_
    rw[←e,show (∫x in dom j,envelope b x)=∫u in b-loc j..P-b-loc j,envelope b u from
      (intervalIntegral.integral_of_le (by change b-loc j≤P-b-loc j;dsimp[P];linarith)).symm]
    apply intervalIntegral.integral_mono_on (by dsimp[P];linarith)
      (Continuous.intervalIntegrable (by dsimp[F,weight];fun_prop (disch:=positivity)) ..)
      (Continuous.intervalIntegrable (show Continuous (envelope b) by unfold envelope;fun_prop) ..)
    intro u hu
    dsimp[F,envelope];rw[show loc j-(u+loc j)=-u by ring,K_even]
    apply mul_le_mul_of_nonneg_right _ (sq_nonneg _)
    have uu:b-loc j≤u ∧ u≤P-b-loc j:=hu
    have q:=hz (u+loc j) (by linarith[uu.1]) (by linarith[uu.2])
    rcases outside j hj with h|h
    · linarith only[q.1,le_abs_self u,h,tp]
    · change P-b+T≤loc j at h;linarith only[q.2,neg_le_abs u,h,tp]
  have bound:=tail_envelope hb hv
  calc _≤∑j∈s,∫u in dom j,envelope b u:=Finset.sum_le_sum each
       _=∫u in ⋃j∈s,dom j,envelope b u:=(integral_biUnion_finset s (fun _ _=>measurableSet_Ioc) pair
            (fun j hj=>bound.1.mono_set (sub j hj))).symm
       _≤∫u in extRegion T,envelope b u:=setIntegral_mono_set bound.1 (Filter.Eventually.of_forall (env_pos hb))
           (Filter.Eventually.of_forall (fun x hx=>by change x∈⋃j∈s,dom j at hx;simp only[Set.mem_iUnion] at hx;obtain ⟨j,hj,hx⟩:=hx;exact sub j hj hx))
       _≤_:=bound.2

/-- No abstract disjointness or summability assumption for the actual line:
period copies are 2πL apart. The omitted set may include either pole or
several full periods. The resulting bB₀+B₁ is once per residue, not per site. -/
theorem all_omitted_copies {L b T t:ℝ}(lp:0<L)(hb:0≤b)(ord:b≤π*L-b)
    (hv:2*π<speed*T)(removed:Set ℤ)
    (outside:∀j∈removed,t+2*π*L*j+T≤b ∨ π*L-b+T≤t+2*π*L*j):
    let F:=fun j:removed=>weightedWindow L b (t+2*π*L*(j.val:ℝ))
    Summable F ∧ (∑'j,F j)≤b*upperTail π 0 T+upperTail π 1 T:=by
  let loc:=fun j:removed=>t+2*π*L*(j.val:ℝ)
  let F:=fun j:removed=>weightedWindow L b (loc j)
  have w:0≤F:=by
    intro j;apply intervalIntegral.integral_nonneg ord
    intro z hz;apply mul_nonneg _ (sq_nonneg _);dsimp[weight]
    apply mul_nonneg lp.le (sin_nonneg_of_nonneg_of_le_pi (div_nonneg (hb.trans hz.1) lp.le) _)
    exact (div_le_iff₀ lp).2 (by linarith[hz.2])
  have bound (s:Finset removed):(∑j∈s,F j)≤b*upperTail π 0 T+upperTail π 1 T:=by
    apply finite_omitted_windows s loc lp hb ord hv (fun j _=>outside j.val j.property)
    intro i _ j _ ne
    have nz:i.val≠j.val:=fun eq=>ne (Subtype.ext eq)
    have ci:1≤|(i.val:ℝ)-(j.val:ℝ)|:=by
      rw[abs_sub_comm (i.val:ℝ) (j.val:ℝ)]
      rcases lt_or_gt_of_ne nz with h|h
      · rw[abs_of_nonneg (by exact_mod_cast sub_nonneg.mpr h.le)];exact_mod_cast (show 1≤j.val-i.val by omega)
      · rw[abs_of_nonpos (by exact_mod_cast sub_nonpos.mpr h.le)];exact_mod_cast (show 1≤ -(j.val-i.val) by omega)
    have pp:0<2*π*L:=by positivity
    rw[show loc i-loc j=2*π*L*((i.val:ℝ)-(j.val:ℝ)) by dsimp[loc];ring,abs_mul,abs_of_pos pp]
    nlinarith only[mul_le_mul_of_nonneg_left ci pp.le,pp,hb]
  have sm:=summable_of_sum_le w bound
  exact ⟨sm,sm.tsum_le_of_sum_le bound⟩
end
end SphericalDesigns.Construction.Window
