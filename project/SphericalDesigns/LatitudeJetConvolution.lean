import SphericalDesigns.LatitudeIntervalJets
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Real Complex Finset
noncomputable section
set_option maxHeartbeats 500000
def translate(k:ℤ)(f:Jets):Jets:=fun j ω=>f j (ν k ω)
lemma translate_chain(k:ℤ){f:Jets}(cf:chain f):chain (translate k f):=by
 intro j ω
 exact (cf j (ν k ω)).comp_sub_const ω (2*π*k)
lemma jets_unique{f:Jets}(hf:chain f)(r:ℕ):iteratedDeriv r (f 0)=f r:=by
 induction r with
 | zero=>rfl
 | succ r ih=>rw[iteratedDeriv_succ,ih];funext ω;exact (hf r ω).deriv
def sourceChain(b:ℝ)(k:ℤ):Jets:=
 prodJet (exponentialJet (-b) 0) (prodJet (translate k tjet) (translate k Bjet))
lemma baseSource(b:ℝ)(k:ℤ)(v:ℝ):
 sourceChain b k 0 v=W v (-b)*(tchar (ν k v)*bchar (ν k v)):=by
 simp only[sourceChain,zero_prod,translate,tjet0,exponentialJet,pow_zero,one_mul,sub_zero]
 have hb:Bjet 0 (ν k v)=bchar (ν k v):=by simpa only[iteratedDeriv_zero] using (congrFun (true_beta_jet 0).symm (ν k v))
 rw[hb];unfold W;congr 2;push_cast;ring
lemma grad_exact(r:ℕ)(b:ℝ)(k:ℤ)(v:ℝ):gradChar r b k v=sourceChain b k r v:=by
 have tc:chain tjet:=tjet_step
 have bc:chain Bjet:=Bjet_step
 have chainS:chain (sourceChain b k):=prod_chain (exponential_chain (-b) 0) (prod_chain (translate_chain k tc) (translate_chain k bc))
 unfold gradChar;rw[←funext (baseSource b k)];exact congrFun (jets_unique chainS r) v
def conv(f g:ℕ→ℂ)(r:ℕ):ℂ:=∑j∈range (r+1),f j*g (r-j)
lemma norm_prod(f g:Jets)(r:ℕ)(v:ℝ):
 prodJet f g r v/(r.factorial:ℂ)=conv (fun j=>f j v/j.factorial) (fun j=>g j v/j.factorial) r:=by
 unfold prodJet conv;rw[sum_div];apply sum_congr rfl;intro j hj
 have h:j≤r:=Nat.le_of_lt_succ (mem_range.mp hj)
 have eq:(r.choose j:ℂ)*j.factorial*(r-j).factorial=(r.factorial:ℂ):=by exact_mod_cast Nat.choose_mul_factorial_mul_factorial h
 have a:(j.factorial:ℂ)≠0:=by exact_mod_cast Nat.factorial_ne_zero _
 have b:((r-j).factorial:ℂ)≠0:=by exact_mod_cast Nat.factorial_ne_zero _
 have d:(r.factorial:ℂ)≠0:=by exact_mod_cast Nat.factorial_ne_zero _
 field_simp;linear_combination (f j v*g (r-j) v)*eq
def expSeries(b v:ℝ)(r:ℕ):ℂ:=((-b:ℝ):ℂ)^r*I^r*W v (-b)/r.factorial
def betaSeries(v:ℝ)(r:ℕ):ℂ:=
 I^r*((jetMoment false r v:ℂ)+(jetMoment true r v:ℂ)*I)/r.factorial
def gradSeries(b:ℝ)(k:ℤ)(v:ℝ):ℕ→ℂ:=
 conv (expSeries b v) (conv (intervalCoeff (ν k v)) (betaSeries (ν k v)))
/-- No higher derivative or shifted-frequency derivative appears on the right:
just two Cauchy products of one exponential, the interval recurrence and the beta moments. -/
theorem true_normalized(r:ℕ)(b:ℝ)(k:ℤ)(v:ℝ):gradChar r b k v/(r.factorial:ℂ)=gradSeries b k v r:=by
 rw[grad_exact,sourceChain,norm_prod]
 have tt(j:ℕ):tjet j (ν k v)/(j.factorial:ℂ)=intervalCoeff (ν k v) j:=normalized_interval ..
 simp only[norm_prod,translate,tt,calc_jet]
 unfold gradSeries expSeries betaSeries exponentialJet W
 simp only[sub_zero,mul_pow];push_cast
 congr 2;funext j;congr 2;ring
#print axioms true_normalized
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic
