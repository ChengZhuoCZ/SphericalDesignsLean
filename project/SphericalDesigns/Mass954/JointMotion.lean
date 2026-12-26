import SphericalDesigns.LatitudeMotionPowers
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Joint
open Real Finset
noncomputable section
set_option maxHeartbeats 800000
/-- The order-n second-order remainder scaled by the actual permitted latitude
excursion, as opposed to replacing every excursion by 1. -/
theorem scaled_remainder (k:ℕ){x h S:ℝ}(sp:0<S)(xp:|x|≤S)(yp:|x+h|≤S):
 |linErr (k+2) x h| ≤ (((k:ℝ)+1)*(k+2)/2)*S^k*h^2:=by
 have n:S≠0:=sp.ne'
 have p:|x/S|≤1:=by rw[abs_div,abs_of_pos sp,div_le_one sp];exact xp
 have q:|x/S+h/S|≤1:=by rw[←add_div,abs_div,abs_of_pos sp,div_le_one sp];exact yp
 have e:=power_motion (k+1) p q
 have eq:linErr (k+2) x h=S^(k+2)*linErr (k+2) (x/S) (h/S):=by
  unfold linErr;rw[←add_div,div_pow,div_pow,div_pow]
  simp only[Nat.add_sub_cancel,show k+2-1=k+1 by omega]
  rw[show S^(k+2)=S^(k+1)*S from pow_succ ..] <;> field_simp
  <;> ring
 rw[eq,abs_mul,abs_of_nonneg (pow_nonneg sp.le _)]
 apply (mul_le_mul_of_nonneg_left e (pow_nonneg sp.le _)).trans
 push_cast;simp only[div_pow];rw[pow_add S k 2];field_simp;ring_nf;apply le_rfl

/-- Within one polygon all points have the same initial height.  First-order
terms must be added WITH SIGN before using the drift bound. -/
theorem local_scaled_motion {I:Type*}[Fintype I](k:ℕ){x T R c E:ℝ}(u:I→ℝ)
 (tp:0≤T)(sp:0<T+R)(xp:|x|≤T)(yp:∀i,|x+u i|≤T+R)(rr:0≤R)(ee:∑i,(u i)^2≤E)
 (hh:|∑i,u i|≤c*E):
 |motionNumer (k+2) x u|≤((k+2:ℝ)*T^(k+1)*c+((k+1:ℝ)*(k+2)/2)*(T+R)^k)*E:=by
 have eq:motionNumer (k+2) x u=((k+2:ℝ)*x^(k+1))*(∑i,u i)+∑i,linErr (k+2) x (u i):=by
  unfold motionNumer linErr;rw[mul_sum,←sum_add_distrib]
  apply sum_congr rfl;intro i _;push_cast;try simp only[show k+2-1=k+1 by omega]
  ring
 have r(k':I):|linErr (k+2) x (u k')|≤(((k:ℝ)+1)*(k+2)/2)*(T+R)^k*(u k')^2:=
  scaled_remainder k sp (xp.trans (by linarith)) (yp k')
 have e:= (abs_sum_le_sum_abs ..).trans (Finset.sum_le_sum (fun i (_:i ∈ (univ:Finset I))=>r i))
 rw[←mul_sum] at e
 have b:=e.trans (mul_le_mul_of_nonneg_left ee (by positivity))
 have a:|((k:ℝ)+2)*x^(k+1)|≤(k+2:ℝ)*T^(k+1):=by
  rw[abs_mul,abs_pow,abs_of_pos (by positivity:0<(k:ℝ)+2)]
  exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (abs_nonneg _) xp _) (by positivity)
 rw[eq];apply (abs_add_le ..).trans
 rw[abs_mul];have z:=mul_le_mul a hh (abs_nonneg _) (by positivity)
 linarith only[z,b]

/-- All orders at the same latitude share one motion budget. The ℓ∞ upper
bound is applied to each total column after its signed coefficients have
combined; the sum of the budgets is paid only once. -/
theorem joined_motion {I J:Type*}[Fintype I][Fintype J]
 (A f B:I→J→ℝ)(w:J→ℝ){rho maxrow:ℝ}
 (wp:∀j,0≤w j)(e:∑j,w j≤rho)(h:∀i j,|f i j|≤B i j*w j)
 (m:∀j,∑i,|A i j| * B i j≤maxrow)(mp:0≤maxrow):
 |∑i,∑j,A i j*f i j|≤maxrow*rho:=by
 rw[Finset.sum_comm]
 apply (abs_sum_le_sum_abs ..).trans
 calc
  _≤∑j,(∑i,|A i j| * B i j)*w j:=by
   apply sum_le_sum;intro j _;apply (abs_sum_le_sum_abs ..).trans
   rw[sum_mul];apply sum_le_sum;intro i _;rw[abs_mul,mul_assoc]
   exact mul_le_mul_of_nonneg_left (h i j) (abs_nonneg _)
  _≤∑j,maxrow*w j:=sum_le_sum (fun j _=>mul_le_mul_of_nonneg_right (m j) (wp j))
  _≤_:=by rw[←mul_sum];exact mul_le_mul_of_nonneg_left e mp
#print axioms joined_motion
#print axioms local_scaled_motion
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Joint
