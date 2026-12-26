import SphericalDesigns.LatitudeAllMoments
namespace SphericalDesigns.Construction.Latitude
open Real Finset
noncomputable section
set_option maxHeartbeats 800000
theorem positive_envelope (n:ℕ){Z V:ℝ}(hZ:0≤Z)(hV:0≤V):
    expanded n (fun _ _ _=>true) Z V (Z^2)≤(Z+sqrt (1/4+2*V+Z^2))^n:=by
  let s:=sqrt (1/4+2*V+Z^2)
  have h:s^2=1/4+2*V+Z^2:=sq_sqrt (by positivity)
  rw[expand_all n Z V (Z^2) s h]
  have ns:0≤s:=sqrt_nonneg _
  have hl:|Z-s|≤Z+s:=by rw[abs_le];constructor <;> linarith
  have hi:=pow_le_pow_left₀ (abs_nonneg (Z-s)) hl n
  rw[←abs_pow] at hi;change _≤(Z+s)^n;linarith only[le_abs_self ((Z-s)^n),hi]

private theorem product_scale (n i j k:ℕ)(d Z V:ℝ):
    summand n i j k (d*Z) (d*V) ((d*Z)^2)=d^(termDegree n i j k)*summand n i j k Z V (Z^2):=by
  unfold summand termDegree;rw[pow_add,pow_add,pow_mul];simp only[mul_pow];ring

private theorem positive_mono (n i j k:ℕ){x y Z V:ℝ}(x0:0≤x)(y0:0≤y)(hx:x≤Z)(hy:y≤V):
    summand n i j k x y (x^2)≤summand n i j k Z V (Z^2):=by
  have a:=x0.trans hx;have b:=y0.trans hy;unfold summand;gcongr <;>positivity

private lemma weighted_term (n i j k:ℕ){b m X Y U V:ℝ}(pb:0<b)(bm:b≤m)
     (XU:|X|≤U)(YV:|Y|≤V)(non:2≤termDegree n i j k):
    m*|summand n i j k (X/m) (Y/m) (-(X/m)^2)|≤b*summand n i j k (U/b) (V/b) ((U/b)^2):=by
  let d:=b/m
  have pm:=pb.trans_le bm
  have d0:0≤d:=by dsimp[d];positivity
  have d1:d≤1:=(div_le_one pm).mpr bm
  have ud:|X/m|≤d*(U/b):=by rw[abs_div,abs_of_pos pm,show d*(U/b)=U/m by dsimp[d];field_simp];gcongr
  have vd:|Y/m|≤d*(V/b):=by rw[abs_div,abs_of_pos pm,show d*(V/b)=V/m by dsimp[d];field_simp];gcongr
  have mm:m*d^termDegree n i j k≤b:=by
    rw[show termDegree n i j k=termDegree n i j k-1+1 by omega,pow_succ]
    have s:=pow_le_one₀ d0 d1 (n:=termDegree n i j k-1)
    have h:m*d=b:=by dsimp[d];field_simp
    nlinarith only[mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right s d0) pm.le,h]
  have ul:0≤U:=(abs_nonneg _).trans XU
  have vl:0≤V:=(abs_nonneg _).trans YV
  rw[abs_term]
  calc
    _≤m*summand n i j k (d*(U/b)) (d*(V/b)) ((d*(U/b))^2):=
      mul_le_mul_of_nonneg_left (positive_mono n i j k (abs_nonneg _) (abs_nonneg _) ud vd) pm.le
    _=m*d^termDegree n i j k*summand n i j k (U/b) (V/b) ((U/b)^2):=by rw[product_scale,mul_assoc]
    _≤_:=mul_le_mul_of_nonneg_right mm (positive_term _ _ _ _ (by positivity) (by positivity) (sq_nonneg _))

private lemma wsum {m b:ℝ}(pm:0≤m)(S:Finset ℕ)(f g:ℕ→ℝ)(q:∀i∈S,m*|f i|≤b*g i):
    m*|∑i∈S,f i|≤b*∑i∈S,g i:=by
  calc _≤m*∑i∈S,|f i|:=mul_le_mul_of_nonneg_left (Finset.abs_sum_le_sum_abs ..) pm
       _≤_:=by rw[Finset.mul_sum,Finset.mul_sum];exact sum_le_sum q

/-- Uniform, all-order absolute coefficient bound, at a lower mass b rather
than at the (possibly arbitrarily growing) actual population m. -/
theorem weighted_all (n:ℕ){b m X Y U V:ℝ}(pb:0<b)(bm:b≤m)(XU:|X|≤U)(YV:|Y|≤V):
    m*|expanded n (fun i j k=>decide (2≤termDegree n i j k)) (X/m) (Y/m) (-(X/m)^2)|≤
       b*((U/b)+sqrt (1/4+2*(V/b)+(U/b)^2))^n:=by
  have ul:0≤U:=(abs_nonneg _).trans XU
  have vl:0≤V:=(abs_nonneg _).trans YV
  have pm:0≤m:=pb.le.trans bm
  apply le_trans _ (mul_le_mul_of_nonneg_left (positive_envelope n (show 0≤U/b by positivity)
    (show 0≤V/b by positivity)) pb.le)
  unfold expanded;apply wsum pm;intro i _
  by_cases he:Even i
  · rw[if_pos he,if_pos he];apply wsum pm;intro j _;apply wsum pm;intro k _
    simp only[decide_eq_true_eq,ite_true];split
    · next h=>exact weighted_term n i j k pb bm XU YV h
    · simp only[abs_zero,mul_zero];exact mul_nonneg pb.le (positive_term _ _ _ _ (by positivity) (by positivity) (sq_nonneg _))
  · simp[he]

end
end SphericalDesigns.Construction.Latitude
