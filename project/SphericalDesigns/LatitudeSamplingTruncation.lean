import SphericalDesigns.LatitudePhysicalDFT
namespace SphericalDesigns.Construction.Latitude.Kernel
open Real Complex Finset Set Filter
noncomputable section
set_option maxHeartbeats 1700000
def far (c:ℤ→ℂ)(J:ℕ)(k:ℤ):ℝ:=if (J:ℤ) < |k| then ‖c k‖ else 0
lemma far_sum {c:ℤ→ℂ}(hs:Summable (fun k=>‖c k‖))(J:ℕ)(jp:0<J){M:ℝ}(mp:0≤M)
    (decay:∀k:ℤ,k≠0→‖c k‖≤M/|(k:ℝ)|^12):
    Summable (far c J) ∧ (∑'k:ℤ,far c J k)≤2*M/(11*(J:ℝ)^11):=by
  have h:Summable (far c J):=Summable.of_nonneg_of_le (fun k=>by unfold far;split <;>positivity)
    (fun k=>by unfold far;split <;>simp [norm_nonneg]) hs
  let p:=fun k:ℕ=>far c J k
  let q:=fun k:ℕ=>far c J (-(k+1:ℤ))
  have hp:Summable p:=h.comp_injective Nat.cast_injective
  have hq:Summable q:=h.comp_injective (show Function.Injective (fun k:ℕ=>-(k+1:ℤ)) from (by intro i j v;apply Nat.cast_injective (R:=ℤ);exact add_right_cancel (neg_inj.mp v)))
  have split:(∑'l:ℤ,far c J l)=(∑'k:ℕ,p k)+(∑'k:ℕ,q k):=by
    rw[←tsum_nat_add_neg_add_one h];exact hp.tsum_add hq
  have pz:(∑k∈range (J+1),p k)=0:=by
    apply sum_eq_zero;intro i hi;have:=mem_range.mp hi
    unfold p far;rw[if_neg];rw[abs_of_nonneg (Int.natCast_nonneg i)];omega
  have qz:(∑k∈range J,q k)=0:=by
    apply sum_eq_zero;intro i hi;have:=mem_range.mp hi
    unfold q far;rw[if_neg];rw[abs_neg,abs_of_nonneg (by omega:0≤(i:ℤ)+1)];omega
  have pos:=coefficient_tail (fun i:ℕ=>c (i:ℤ)) M J jp mp (fun k=>by
    have d:=decay ((J+k+1:ℕ):ℤ) (by omega);push_cast at d;rw[abs_of_nonneg (by positivity)] at d;simpa only[mul_one_div] using d)
  have neg:=coefficient_tail (fun i:ℕ=>c (-(i:ℤ))) M J jp mp (fun k=>by
    have d:=decay (-((J+k+1:ℕ):ℤ)) (by omega);push_cast at d;rw[abs_neg,abs_of_nonneg (by positivity)] at d;simpa only[mul_one_div] using d)
  have ep(k:ℕ):p (k+(J+1))=‖c (J+k+1:ℕ)‖:=by
    simp only[p,far,abs_of_nonneg (Int.natCast_nonneg _),if_pos (show (J:ℤ)<(k+(J+1):ℕ) by omega)];congr 2;omega
  have eq(k:ℕ):q (k+J)=‖c (-(J+k+1:ℕ):ℤ)‖:=by
    simp only[q,far,abs_neg,abs_of_nonneg (show 0≤((k+J:ℕ):ℤ)+1 by omega),if_pos (show (J:ℤ)<((k+J:ℕ):ℤ)+1 by omega)];congr 3;push_cast;ring
  have pp:=hp.sum_add_tsum_nat_add (J+1);have qq:=hq.sum_add_tsum_nat_add J
  simp only[pz,qz,zero_add,ep,eq] at pp qq
  refine ⟨h,?_⟩;rw[split,←pp,←qq];apply (add_le_add pos neg).trans_eq;ring
def cancelRow (c:ℤ→ℂ)(center:ℤ→ℤ)(r k:ℤ):ℂ:=if center k=r ∧ k≠r then c k else 0
theorem fold_error {c:ℤ→ℂ}{center:ℤ→ℤ}(P:Finset ℤ)(J:ℕ)
    (hs:Summable (fun k=>‖c k‖))(fix:∀r∈P,center r=r)
    (remote:∀r∈P,∀k,center k=r→k≠r→(J:ℤ) < |k|)
    (v:ℤ→ℂ)(hv:∀r∈P,HasSum (fun k:ℤ=>if center k=r then c k else 0) (v r)):
    (∑r∈P,‖v r-c r‖)≤∑'k:ℤ,far c J k:=by
  classical
  have hz(r:ℤ):Summable (fun k=>‖cancelRow c center r k‖):=by
    apply Summable.of_nonneg_of_le (fun _=>norm_nonneg _) _ hs;intro k;unfold cancelRow;split <;>simp[norm_nonneg]
  have sr(r:ℤ)(hr:r∈P):HasSum (cancelRow c center r) (v r-c r):=by
    apply ((hv r hr).sub (hasSum_ite_eq r (c r))).congr_fun;intro k;unfold cancelRow
    by_cases hk:k=r
    · subst k;simp[fix r hr]
    · simp[hk]
  have one(r:ℤ)(hr:r∈P):‖v r-c r‖≤∑'k:ℤ,‖cancelRow c center r k‖:=by
    rw[←(sr r hr).tsum_eq];exact norm_tsum_le_tsum_norm (hz r)
  have major (k:ℤ):(∑r∈P,‖cancelRow c center r k‖)≤far c J k:=by
    by_cases hd:center k∈P
    · rw[sum_eq_single (center k)]
      · unfold cancelRow;by_cases eq:k=center k
        · rw[if_neg (fun t=>t.2 eq),norm_zero];unfold far;split <;>positivity
        · rw[if_pos ⟨rfl,eq⟩];simp only[far,if_pos (remote _ hd k rfl eq),le_refl]
      · intro r hr diff;unfold cancelRow;rw[if_neg (fun h=>diff h.1.symm),norm_zero]
      · simp[hd]
    · rw[sum_eq_zero];unfold far;split <;>positivity
      intro r hr;unfold cancelRow;rw[if_neg (fun h: center k=r ∧ k≠r =>hd (h.1.symm ▸ hr)),norm_zero]
  have ht:=hasSum_sum (s:=P) (fun r _=>(hz r).hasSum)
  have ht':Summable (far c J):=Summable.of_nonneg_of_le (fun k=>by unfold far;split <;>positivity)
    (fun k=>by unfold far;split <;>simp[norm_nonneg]) hs
  exact (sum_le_sum one).trans (ht.tsum_eq ▸ ht.summable.tsum_le_tsum major ht')
end
end SphericalDesigns.Construction.Latitude.Kernel
