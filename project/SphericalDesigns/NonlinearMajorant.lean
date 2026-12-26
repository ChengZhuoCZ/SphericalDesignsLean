import SphericalDesigns.LatitudePolynomial.Defs
namespace SphericalDesigns.Construction.Latitude
open Real Finset
noncomputable section
/-- Enlarging a lower mass cannot enlarge a nonconstant monomial bound after
the outside factor m is included. The reserve degree ≥2 used in the certificate
in particular rules out the constant obstruction. -/
theorem scale_term (p:Term){a m X Y U V:ℝ}(pa:0<a)(am:a≤m)(xu:|X|≤U)(yv:|Y|≤V)
    (pos:1≤p.2.1+p.2.2):
    m*|value (X/m) (Y/m) p| ≤ a*absValue (U/a) (V/a) p:=by
  have pm:0<m:=pa.trans_le am
  have u:0≤U:=(abs_nonneg _).trans xu
  have v:0≤V:=(abs_nonneg _).trans yv
  let d:=a/m
  have dr:0≤d:=div_nonneg pa.le pm.le
  have dl:d≤1:=(div_le_one pm).mpr am
  have hp:m*d^((p.2.1+p.2.2))≤a:=by
    have su:p.2.1+p.2.2=(p.2.1+p.2.2-1)+1:=by omega
    rw[su,pow_succ]
    have hn:d^(p.2.1+p.2.2-1)≤1:=pow_le_one₀ dr dl
    have eq:m*d=a:=by dsimp[d];field_simp
    nlinarith only[mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hn dr) pm.le,eq]
  have eu:|X/m|≤d*(U/a):=by rw[abs_div,abs_of_pos pm,show d*(U/a)=U/m by dsimp[d];field_simp];gcongr
  have ev:|Y/m|≤d*(V/a):=by rw[abs_div,abs_of_pos pm,show d*(V/a)=V/m by dsimp[d];field_simp];gcongr
  have uu:0≤U/a:=by positivity
  have vv:0≤V/a:=by positivity
  dsimp[value,absValue];rw[abs_mul,abs_mul,abs_pow,abs_pow]
  calc
    _≤m*(|((p.1:ℚ):ℝ)| *(d*(U/a))^p.2.1*(d*(V/a))^p.2.2):=by
      apply mul_le_mul_of_nonneg_left _ pm.le
      exact mul_le_mul (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (abs_nonneg _) eu _) (abs_nonneg _))
        (pow_le_pow_left₀ (abs_nonneg _) ev _) (by positivity) (by positivity)
    _=m*d^(p.2.1+p.2.2)*(|((p.1:ℚ):ℝ)| *(U/a)^p.2.1*(V/a)^p.2.2):=by rw[pow_add,mul_pow,mul_pow];ring
    _≤_:=mul_le_mul_of_nonneg_right hp (by positivity)

private lemma list_majorant (l:List Term){m a z v Z V:ℝ}(pm:0≤m)
    (each:∀p∈l,m*|value z v p|≤a*absValue Z V p):
    m*|(l.map (value z v)).sum|≤a*(l.map (absValue Z V)).sum:=by
  induction l with
  | nil=>simp
  | cons p l ih=>
    have r:=ih (fun q h=>each q (List.mem_cons_of_mem p h))
    have h:=each p (by simp)
    simp only[List.map_cons,List.sum_cons]
    have lt:=mul_le_mul_of_nonneg_left (abs_add_le (value z v p) (l.map (value z v)).sum) pm
    linarith only[lt,h,r]

theorem entry_majorant (n:ℕ){a m X Y U V:ℝ}(pa:0<a)(am:a≤m)(xu:|X|≤U)(yv:|Y|≤V):
    m*|((terms n).map (value (X/m) (Y/m))).sum|≤
      a*((terms n).map (absValue (U/a) (V/a))).sum:=
  list_majorant (terms n) (pa.le.trans am) (fun p h=>scale_term p pa am xu yv
    (by have :=terms_nonlinear n p h;omega))
end
end SphericalDesigns.Construction.Latitude
