import SphericalDesigns.BetaNormCertificates
import Mathlib.Analysis.SpecificLimits.Basic
namespace SphericalDesigns.Construction.Latitude.Beta
open Real Finset
noncomputable section
set_option maxHeartbeats 2200000
def between :ℚ:=17/16
def shapePoly (n:ℕ):ℚ:=(n:ℚ)^12+2*∑i:Fin 12,
    (Nat.choose 12 (i.val+1):ℚ)*gammaUpper i*(n:ℚ)^(11-i.val)
def ampli (n:ℕ):ℚ:=4*(114/100:ℚ)^(n-1)
def Mhat (n:ℕ):ℚ:=ampli n*shapePoly n/(2*(314/100:ℚ))^12
def Ahat (n:ℕ):ℚ:=255*ampli n+2*Mhat n/(11*124^11)
def Bhat (n:ℕ):ℚ:=2520*(9/10)^n+(16/100:ℚ)^2*(n:ℚ)^2*(106/100)^n
def powerTail (n:ℕ):ℚ:=Ahat n*Bhat n/n.factorial
theorem first_cert :2*powerTail 16<4/10000000:=by decide +kernel
theorem step_cert :(106/100:ℚ)*(114/100)*between^14/17<1/2:=by norm_num[between]
private lemma positive_all (n:ℕ):0≤shapePoly n ∧ 0≤Mhat n ∧ 0≤Ahat n ∧ 0≤Bhat n ∧ 0≤powerTail n:=by
  have each:(0:ℚ)≤∑i:Fin 12,(Nat.choose 12 (i.val+1):ℚ)*gammaUpper i*(n:ℚ)^(11-i.val):=by
    apply sum_nonneg;intro i _
    have pp:0≤gammaUpper i:=(norm_arithmetic i).1.le;positivity
  have a:0≤shapePoly n:=by unfold shapePoly;positivity
  have p:0≤ampli n:=by unfold ampli;positivity
  have m:0≤Mhat n:=by unfold Mhat;positivity
  have b:0≤Bhat n:=by unfold Bhat;positivity
  have u:0≤Ahat n:=by unfold Ahat;positivity
  exact ⟨a,m,u,b,by unfold powerTail;positivity⟩
private lemma power_growth (n j k:ℕ)(h:16≤n)(jk:j≤k):
    (((n+1:ℕ):ℚ))^j≤between^k*(n:ℚ)^j:=by
  have hn:(16:ℚ)≤n:=by exact_mod_cast h
  have a:((n+1:ℕ):ℚ)≤between*n:=by unfold between;push_cast;linarith only[hn]
  have s:=pow_le_pow_left₀ (Nat.cast_nonneg (α:=ℚ) _) a j
  rw[mul_pow] at s
  exact s.trans (mul_le_mul_of_nonneg_right (pow_le_pow_right₀ (by norm_num[between]) jk) (by positivity))
private lemma growth (n:ℕ)(h:16≤n):
    Ahat (n+1)≤(114/100)*between^12*Ahat n ∧
    Bhat (n+1)≤(106/100)*between^2*Bhat n:=by
  have p:=positive_all n
  have sums:(∑i:Fin 12,(Nat.choose 12 (i.val+1):ℚ)*gammaUpper i*((n+1:ℕ):ℚ)^(11-i.val))≤
      between^12*∑i:Fin 12,(Nat.choose 12 (i.val+1):ℚ)*gammaUpper i*(n:ℚ)^(11-i.val):=by
    rw[Finset.mul_sum];apply sum_le_sum;intro i _
    have pos:0≤(Nat.choose 12 (i.val+1):ℚ)*gammaUpper i:=mul_nonneg (Nat.cast_nonneg _) (norm_arithmetic i).1.le
    convert mul_le_mul_of_nonneg_left (power_growth n (11-i.val) 12 h (by omega)) pos using 1 <;>ring
  have pg:shapePoly (n+1)≤between^12*shapePoly n:=by
    unfold shapePoly;nlinarith only[sums,power_growth n 12 12 h (by omega)]
  have ag:ampli (n+1)=(114/100)*ampli n:=by
    unfold ampli;rw[show n+1-1=n-1+1 by omega,pow_succ];ring
  have a0:0≤ampli n:=by unfold ampli;positivity
  have m:Mhat (n+1)≤114/100*between^12*Mhat n:=by
    unfold Mhat;rw[ag]
    have d:=mul_le_mul_of_nonneg_left pg (show 0≤114/100*ampli n by positivity)
    apply (div_le_iff₀ (by norm_num)).mpr;convert d using 1 <;>ring
  constructor
  · unfold Ahat;rw[ag]
    have x:(1:ℚ)≤between^12:=one_le_pow₀ (by norm_num[between])
    have aa:=mul_le_mul_of_nonneg_right x a0
    nlinarith only[aa,m]
  · unfold Bhat
    have s:=power_growth n 2 2 h (by omega)
    have g:=mul_le_mul_of_nonneg_right s (show 0≤(106/100:ℚ)^n by positivity)
    have e:=mul_le_mul_of_nonneg_right (show (9/10:ℚ)≤106/100*between^2 by norm_num[between])
      (show 0≤(9/10:ℚ)^n by positivity)
    rw[pow_succ (9/10:ℚ),pow_succ (106/100:ℚ)]
    nlinarith only[g,e]

theorem half_each (n:ℕ)(h:16≤n):powerTail (n+1)≤1/2*powerTail n:=by
  obtain ⟨ha,hb⟩:=growth n h
  have p:=positive_all n
  have p':=positive_all (n+1)
  have v:=mul_le_mul ha hb p'.2.2.2.1 (mul_nonneg (by norm_num[between]) p.2.2.1)
  have hh:((106/100:ℚ)*(114/100)*between^14)≤(n+1:ℕ)/2:=by
    have nn:(16:ℚ)≤n:=by exact_mod_cast h
    push_cast;linarith only[nn,step_cert]
  have w:=mul_le_mul_of_nonneg_right hh (mul_nonneg p.2.2.1 p.2.2.2.1)
  unfold powerTail;rw[Nat.factorial_succ,Nat.cast_mul]
  have pp:(0:ℚ)<n.factorial:=by positivity
  have gg:(0:ℚ)<(n+1:ℕ):=by positivity
  apply (div_le_iff₀ (mul_pos gg pp)).mpr
  rw[div_eq_mul_inv];field_simp
  change _≤_ at w
  rw[show between^14=between^12*between^2 by ring] at w
  nlinarith only[w,v]

theorem real_tail :
    Summable (fun k:ℕ=>(powerTail (16+k):ℝ)) ∧ (∑'k:ℕ,(powerTail (16+k):ℝ))<4/10000000:=by
  have pos (k:ℕ):0≤(powerTail (16+k):ℝ):=by exact_mod_cast (positive_all (16+k)).2.2.2.2
  have gb (k:ℕ):(powerTail (16+k):ℝ)≤(1/2:ℝ)^k*(powerTail 16:ℝ):=by
    induction k with
    | zero=>simp
    | succ k ih=>
      have t:(powerTail (16+k+1):ℝ)≤(1/2:ℝ)*powerTail (16+k):=by
        have lt :=(Rat.cast_le (K:=ℝ)).mpr (half_each (16+k) (by omega));push_cast at lt;exact lt
      change (powerTail (16+k+1):ℝ)≤_;rw[pow_succ];nlinarith only[t,mul_le_mul_of_nonneg_left ih (by norm_num:0≤(1/2:ℝ))]
  have h:HasSum (fun k:ℕ=>(1/2:ℝ)^k*(powerTail 16:ℝ)) ((2:ℝ)*(powerTail 16:ℝ)):=by
    convert (hasSum_geometric_of_lt_one (by norm_num:0≤(1/2:ℝ)) (by norm_num)).mul_right (powerTail 16:ℝ) using 1 <;>norm_num
  have s:=Summable.of_nonneg_of_le pos gb h.summable
  refine ⟨s,(le_trans (s.tsum_le_tsum gb h.summable) h.tsum_eq.le).trans_lt ?_⟩
  have r:=(Rat.cast_lt (K:=ℝ)).mpr first_cert;push_cast at r;exact r
end
end SphericalDesigns.Construction.Latitude.Beta
