import SphericalDesigns.LatitudeAllMoments
namespace SphericalDesigns.Construction.Latitude
open Real Finset
noncomputable section
set_option maxHeartbeats 800000
/-- Removing all degrees at least two from the actual binomial expansion
leaves only the constant and the differential computed at the origin. -/
theorem low_projection (n:ℕ)(hn:2≤n)(z v q:ℝ):
 expanded n (fun i j k=>decide (termDegree n i j k<2)) z v q =
    (if Even n then (1/2:ℝ)^n+n*(1/2:ℝ)^(n-2)*v else n*(1/2:ℝ)^(n-1)*z):=by
  let f:=fun i j k=>summand n i j k z v q
  have inn (i j:ℕ): (∑k∈range (i/2-j+1), if decide (termDegree n i j k<2) then f i j k else 0)=
      if n-i+j<2 then f i j 0 else 0:=by
    rw[sum_eq_single 0];simp[termDegree]
    · intro k hk h0
      simp only[decide_eq_true_eq,termDegree];rw[if_neg (by omega)]
    · simp
  have mid (i:ℕ)(hi:i≤n)(ep:Even i):
      (∑j∈range (i/2+1), if n-i+j<2 then f i j 0 else 0)=
      (if i=n then f i 0 0+f i 1 0 else if i=n-1 then f i 0 0 else 0):=by
    by_cases h:i=n
    · subst i;rw[if_pos rfl]
      have dd:0<n/2:=by omega
      have eq:∀j∈range (n/2+1),(if n-n+j<2 then f n j 0 else 0)=
         (if j=0 then f n 0 0 else 0)+(if j=1 then f n 1 0 else 0):=by
        intro j hj;by_cases a:j=0
        · subst j;simp
        · by_cases b:j=1
          · subst j;simp
          · simp[a,b,show ¬j<2 by omega]
      rw[Finset.sum_congr rfl eq,sum_add_distrib];simp[dd]
    · rw[if_neg h];by_cases hp:i=n-1
      · rw[if_pos hp,sum_eq_single 0]
        · rw[if_pos (by omega)]
        · intro j hj hj0;rw[if_neg (by omega)]
        · simp
      · rw[if_neg hp];apply sum_eq_zero;intro j hj;rw[if_neg (by omega)]
  have outer:expanded n (fun i j k=>decide (termDegree n i j k<2)) z v q=
    (if Even n then f n 0 0+f n 1 0 else f (n-1) 0 0):=by
    change (∑i∈range (n+1),if Even i then ∑j∈range (i/2+1),∑k∈range (i/2-j+1),
      if decide (termDegree n i j k<2) then f i j k else 0 else 0)=_
    simp_rw[inn]
    by_cases en:Even n
    · rw[if_pos en,Finset.sum_eq_single n]
      · rw[if_pos en];change (∑j∈range (n/2+1), _) = _
        rw[mid n le_rfl en,if_pos rfl]
      · intro i hi neq;by_cases e:Even i
        · rw[if_pos e];change (∑j∈range (i/2+1), _) = _
          rw[mid i (by simpa [Nat.lt_succ_iff] using hi) e,if_neg neq,if_neg (by rcases en with ⟨a,ha⟩;rcases e with ⟨b,hb⟩;omega)]
        · rw[if_neg e]
      · simp
    · rw[if_neg en,Finset.sum_eq_single (n-1)]
      · have e:Even (n-1):=by obtain ⟨a,ha⟩:=Nat.not_even_iff_odd.mp en;exact ⟨a,by omega⟩
        rw[if_pos e];change (∑j∈range ((n-1)/2+1), _) = _
        rw[mid (n-1) (Nat.sub_le ..) e,if_neg (by omega),if_pos rfl]
      · intro i hi neq;by_cases e:Even i
        · rw[if_pos e];change (∑j∈range (i/2+1), _) = _
          rw[mid i (by simpa [Nat.lt_succ_iff] using hi) e,if_neg (by rintro rfl;exact en e),if_neg neq]
        · rw[if_neg e]
      · intro e;exact False.elim (e (mem_range.mpr (by omega)))
  rw[outer];by_cases en:Even n
  · rw[if_pos en,if_pos en];obtain ⟨a,ha⟩:=en;have hn':n=2*a:=by omega
    have h1: n-2=2*(a-1):=by omega
    dsimp only[f];rw[hn'];simp only[summand,Nat.choose_self,Nat.sub_self,Nat.choose_zero_right,
        Nat.choose_one_right,Nat.cast_one,Nat.sub_zero,pow_zero,one_mul,mul_one,pow_one,
        Nat.mul_div_cancel_left _ (by decide:0<2)]
    rw[show 2*a-2=2*(a-1) by omega,pow_mul,pow_mul];push_cast;norm_num;ring
  · rw[if_neg en,if_neg en];obtain ⟨a,ha⟩:=Nat.not_even_iff_odd.mp en;have hn':n=2*a+1:=by omega
    have d:n-1=2*a:=by omega
    rw[d];unfold f summand;rw[show n-(2*a)=1 by omega,hn',Nat.choose_succ_self_right]
    simp only[Nat.choose_zero_right,Nat.cast_one,Nat.sub_zero,pow_zero,mul_one,pow_one,
        Nat.mul_div_cancel_left _ (by decide:0<2)]
    rw[pow_mul];norm_num;ring

theorem real_nonlinear (n:ℕ)(hn:2≤n)(z v s:ℝ)(eq:s^2=1/4+2*v-z^2):
    rawMoment n z s-originLinear n z v=nonlinear n z v:=by
  have sumP:expanded n (fun _ _ _=>true) z v (-z^2)=
      expanded n (fun i j k=>decide (termDegree n i j k<2)) z v (-z^2)+
      expanded n (fun i j k=>decide (2≤termDegree n i j k)) z v (-z^2):=by
    unfold expanded;rw[←sum_add_distrib];apply sum_congr rfl;intro i _
    split
    · rw[←sum_add_distrib];apply sum_congr rfl;intro j _;rw[←sum_add_distrib];apply sum_congr rfl;intro k _
      by_cases h:2≤termDegree n i j k <;>simp[h,lt_of_not_ge,not_lt_of_ge]
    · simp
  rw[expand_all n z v (-z^2) s (by linarith),low_projection n hn] at sumP
  unfold rawMoment originLinear nonlinear
  have h0:(n.factorial:ℝ)≠0:=by exact_mod_cast Nat.factorial_ne_zero n
  have re:((z+s)^n+(z-s)^n)/(2*(n.factorial:ℝ))=(((z+s)^n+(z-s)^n)/2)/(n.factorial:ℝ):=by ring
  rw[re,sumP];ring

end
end SphericalDesigns.Construction.Latitude
