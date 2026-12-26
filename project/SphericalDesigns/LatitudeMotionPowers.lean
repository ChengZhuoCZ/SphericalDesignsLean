import SphericalDesigns.WeightedOddTail
namespace SphericalDesigns.Construction.Latitude
open Real Finset
noncomputable section
set_option maxHeartbeats 1000000
def linErr (k:ℕ)(x h:ℝ):ℝ:=(x+h)^k-x^k-k*x^(k-1)*h
/-- Scalar endpoint Taylor bound, using only that both values are in the unit
interval. This slightly simpler bound suffices for the order ≥16 tail. -/
theorem power_motion (k:ℕ){x h:ℝ}(xp:|x|≤1)(yp:|x+h|≤1):
    |linErr (k+1) x h|≤((k:ℝ)*(k+1)/2)*h^2:=by
  induction k with
  | zero=>simp[linErr]
  | succ n ih=>
    have rec0 : linErr (n+1+1) x h=(x+h)*linErr (n+1) x h+(n+1:ℕ)*x^n*h^2:=by
      simp only[linErr,Nat.add_sub_cancel,Nat.cast_add,Nat.cast_one];rw[pow_succ (x+h) (n+1),pow_succ x (n+1),pow_succ x n];ring
    rw[rec0];apply (abs_add_le ..).trans
    have t:=mul_le_mul yp ih (abs_nonneg _) zero_le_one
    have v:|x^n|≤1:=by rw[abs_pow];exact pow_le_one₀ (abs_nonneg _) xp
    have u:=mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left v (Nat.cast_nonneg (α:=ℝ) (n+1))) (sq_nonneg h)
    simp only[abs_mul,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) (n+1)),abs_of_nonneg (sq_nonneg h)];push_cast at *;nlinarith only[t,u]
def motionNumer {I:Type*}[Fintype I](b:ℕ)(x:ℝ)(v:I→ℝ):ℝ:=∑i,((x+v i)^b-x^b)
/-- All individual scalar latitude movements in a single polygon, before division by b!. -/
theorem ring_motion {I:Type*}[Fintype I](n:ℕ){x e:ℝ}(v:I→ℝ)(xp:|x|≤1)(yp:∀i,|x+v i|≤1)
    (sq:(∑i,(v i)^2)≤e)(drift:|∑i,v i|≤(13/100)*e):
    |motionNumer (n+1) x v|≤((n+1:ℝ)*(13/100)+(n:ℝ)*(n+1)/2)*e:=by
  have en:0≤e:=(sum_nonneg (fun i _=>sq_nonneg (v i))).trans sq
  have eq:motionNumer (n+1) x v=((n+1:ℝ)*x^n)*(∑i,v i)+∑i,linErr (n+1) x (v i):=by
    unfold motionNumer linErr;rw[mul_sum,←sum_add_distrib];apply sum_congr rfl;intro i _;simp
  have absx:|x^n|≤1:=by rw[abs_pow];exact pow_le_one₀ (abs_nonneg _) xp
  have coef:|((n+1:ℝ)*x^n)|≤(n+1:ℝ):=by rw[abs_mul,abs_of_nonneg (by positivity:0≤(n+1:ℝ))];simpa using mul_le_mul_of_nonneg_left absx (show 0≤(n+1:ℝ) by positivity)
  have e0:=mul_le_mul coef drift (abs_nonneg _) (by positivity : 0≤(n+1:ℝ))
  have er:|∑i,linErr (n+1) x (v i)|≤(n:ℝ)*(n+1)/2*e:=by
    apply (abs_sum_le_sum_abs ..).trans
    calc ∑i,|linErr (n+1) x (v i)|≤∑i,((n:ℝ)*(n+1)/2)*(v i)^2:=sum_le_sum (fun i _=>power_motion n xp (yp i))
      _≤_:=by rw[←mul_sum];exact mul_le_mul_of_nonneg_left sq (by positivity)
  rw[eq];exact (abs_add_le ..).trans (by rw[abs_mul];linarith only[e0,er])
/-- A site's multiple polygons share the SAME total energy budget. -/
theorem site_motion {G I:Type*}[Fintype G][Fintype I](n:ℕ)(x:G→ℝ)(v:G→I→ℝ)(e:G→ℝ)
    (xp:∀g,|x g|≤1)(yp:∀g i,|x g+v g i|≤1)
    (sq:∀g,(∑i,(v g i)^2)≤e g)(drift:∀g,|∑i,v g i|≤(13/100)*e g)
    (budget:(∑g,e g)≤(16/100:ℝ)^2):
    |∑g,motionNumer (n+1) (x g) (v g)|≤(16/100:ℝ)^2*((n+1:ℝ)^2*(106/100:ℝ)^(n+1)):=by
  apply (abs_sum_le_sum_abs ..).trans
  have tot:(∑g,|motionNumer (n+1) (x g) (v g)|)≤((n+1:ℝ)*(13/100)+n*(n+1)/2)*(16/100:ℝ)^2:=by
    calc _≤∑g,((n+1:ℝ)*(13/100)+n*(n+1)/2)*e g:=sum_le_sum (fun g _=>ring_motion n (v g) (xp g) (yp g) (sq g) (drift g))
      _≤_:=by rw[←mul_sum];exact mul_le_mul_of_nonneg_left budget (by positivity)
  apply tot.trans
  have h:1≤(106/100:ℝ)^(n+1):=one_le_pow₀ (by norm_num)
  have u:=mul_le_mul_of_nonneg_left h (sq_nonneg (n+1:ℝ))
  nlinarith only[u,Nat.cast_nonneg (α:=ℝ) n,sq_nonneg (n:ℝ)]
end
end SphericalDesigns.Construction.Latitude
