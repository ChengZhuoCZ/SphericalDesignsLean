import SphericalDesigns.PolarRicRatio
import SphericalDesigns.PolarBinomialSeries
open Real Finset
namespace SphericalDesigns.Polar.RicCert
noncomputable section
set_option maxHeartbeats 900000
def pref(m k:ℕ):ℝ:=2*(waveNorm m k)^2/(((m:ℝ)+k)*(m+k+1))
def mass(m a b k:ℕ):ℝ:=pref m k*(ampCap b)^m*(rawWave m (m+k) (ztop a))^2
lemma pref_non(m k:ℕ):0≤pref m k:=by unfold pref;positivity
lemma amp_non(b:ℕ):0≤ampCap b:=by unfold ampCap;positivity
lemma mass_non(m a b k:ℕ):0≤mass m a b k:=by unfold mass;exact mul_nonneg (mul_nonneg (pref_non ..) (pow_nonneg (amp_non _) _)) (sq_nonneg _)
lemma transport(m k:ℕ)(m0:0<m):
 let n:ℝ:=m+k
 (2*n+1)*(n+2)*(2*m+k+1)*pref m (k+1)=(2*n+3)*n*(k+1)*pref m k:=by
 dsimp;unfold pref;rw[waveNorm_sq,waveNorm_sq,Nat.factorial_succ,show 2*m+(k+1)=2*m+k+1 by omega,Nat.factorial_succ (2*m+k)]
 have mP:0<(m:ℝ):=by exact_mod_cast m0
 push_cast
 have f:(2*m+k).factorial≠0:=Nat.factorial_ne_zero _
 field_simp <;>ring

lemma raw_constant(m:ℕ)(x:ℝ):rawWave m m x=rawWave m m 1:=by
 induction m with
 |zero=>apply Complex.ofReal_injective;rw[rawWave_complex,rawWave_complex];simp[legD,legendre,Polynomial.shiftedLegendre]
 |succ m ih=>rw[raw_diagonal_step,raw_diagonal_step,ih]

lemma start_amp(m a b:ℕ)(mp:0<m): mass m a b 0≤(start m b:ℝ)/B:=by
 have M:0<(m:ℝ):=by exact_mod_cast mp
 have n:0<(fact m)^2*m*(m+1)*Q^(2*m):=by
  rw[fact_eq]
  have qP:0<Q:=by decide
  exact Nat.mul_pos (Nat.mul_pos (Nat.mul_pos (pow_pos (Nat.factorial_pos _) _) mp) (Nat.succ_pos _)) (pow_pos qP _)
 have bd:=ceil_mul (B*2*(2*m+1)*fact (2*m)*(b*(Q-b))^m) _ n
 have num:(B:ℝ)*2*(2*m+1)*(2*m).factorial*((b:ℝ)*(Q-b:ℕ))^m ≤ (start m b:ℝ)*((m.factorial:ℝ)^2*m*(m+1)*(Q:ℝ)^(2*m)):=by
  unfold start;rw[←fact_eq (2*m),←fact_eq m];exact_mod_cast bd
 have ed:mass m a b 0=(2*(2*(m:ℝ)+1)*(2*m).factorial*((b:ℝ)*(Q-b:ℕ))^m)/((m.factorial:ℝ)^2*m*(m+1)*(Q:ℝ)^(2*m)):=by
  unfold mass pref ampCap
  rw[waveNorm_sq];simp only[Nat.add_zero] ;rw[raw_constant]
  have ee:=BinomialSeed.edge_closed 0 m
  simp only[Nat.zero_add,Nat.factorial_zero,Nat.cast_one,mul_one,BinomialSeed.edge] at ee
  rw[ee,show m+m=2*m by omega]
  simp only[Nat.add_zero,Nat.cast_zero,add_zero,Nat.factorial_zero,Nat.cast_one,mul_one]
  have c4:(4:ℝ)^m=(2^m)^2:=by rw[show (4:ℝ)=2^2 by norm_num,←pow_mul,←pow_mul,mul_comm 2 m]
  have pq:(Q:ℝ)^(2*m)=((Q:ℝ)^2)^m:=by rw[pow_mul]
  rw[pq];simp only[mul_pow,div_pow,c4]
  field_simp [M.ne',qf.ne'] <;>ring
 rw[ed]
 have Fp:(0:ℝ)<m.factorial:=by positivity
 have denP:0<(m.factorial:ℝ)^2*m*(m+1)*(Q:ℝ)^(2*m):=mul_pos (mul_pos (mul_pos (pow_pos Fp _) M) (by positivity)) (pow_pos qf _)
 apply (div_le_div_iff₀ denP bf).mpr
 linarith only[num]
#print axioms transport
#print axioms start_amp
end
end SphericalDesigns.Polar.RicCert
