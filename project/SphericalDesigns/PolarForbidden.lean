import SphericalDesigns.WaveSeed
import Mathlib.Analysis.Calculus.MeanValue
namespace SphericalDesigns.Polar.Forbidden
open Real Polynomial Set
noncomputable section
set_option maxHeartbeats 600000
/-- A uniform forbidden band for the two intermediate modes (also valid
for all larger m). No Sturm comparison or root isolator is assumed. -/
theorem off_cap {m k:ℕ}(m0:60≤m)(hi:m+k+1≤954):waveOff m k≤4993/10000:=by
 have pm:(60:ℝ)≤m:=by exact_mod_cast m0
 have ph:((m:ℝ)+k+1)≤954:=by exact_mod_cast hi
 have a2:=sq_le_sq₀ (by positivity:0≤(m:ℝ)+k+1) (by norm_num:0≤(954:ℝ))|>.mpr ph
 have b2:=sq_le_sq₀ (by norm_num:0≤(60:ℝ)) (Nat.cast_nonneg m)|>.mpr pm
 apply (sq_le_sq₀ (waveOff_pos ..).le (by norm_num)).mp
 rw[waveOff_sq];apply (div_le_iff₀ (by positivity)).mpr
 nlinarith only[a2,b2]

lemma nondiag {m k:ℕ}(m0:60≤m)(tol:m+k+1≤954){x:ℝ}(cap:4993/5000≤x):
 0≤actualWave m k 1 x ∧ actualWave m k 1 x≤actualWave m (k+1) 1 x:=by
 induction k with
 |zero=>
  have hh:0≤actualWave m 0 1 x:=by
    rw[actual_seed_diagonal,one_pow,mul_one];apply Finset.prod_nonneg;intro i _;unfold ds;positivity
  refine ⟨hh,?_⟩;rw[actual_seed_next];apply (le_div_iff₀ (waveOff_pos ..)).mpr
  calc _≤actualWave m 0 1 x*x:=
        mul_le_mul_of_nonneg_left (le_trans (off_cap m0 tol) (by linarith only[cap])) hh
       _=_:=mul_comm _ _
 |succ k ih=>
  have old:=ih (by omega)
  have a:=off_cap (k:=k) m0 (by omega)
  have b:=off_cap (k:=k+1) m0 (by omega)
  have p:=old.1.trans old.2
  refine ⟨p,?_⟩
  apply (mul_le_mul_left (waveOff_pos m (k+1))).mp
  rw[show k+1+1=k+2 by omega,actual_wave_jacobi]
  have h₀:=mul_le_mul_of_nonneg_left old.2 (waveOff_pos m k).le
  have h₁:=mul_le_mul_of_nonneg_right (show waveOff m k+waveOff m (k+1)≤x by linarith only[a,b,cap]) p
  linarith only[h₀,h₁]

theorem nonnegative {m n:ℕ}(m0:60≤m)(n0:n≤953){x:ℝ}(cap:4993/5000≤x):
 0≤rawWave m n x:=by
 by_cases o:m≤n
 · obtain ⟨k,rfl⟩:=Nat.exists_eq_add_of_le o
   have h:0≤actualWave m k 1 x:=(nondiag m0 (by omega) cap).1
   simpa only[actualWave,one_pow,mul_one,mul_nonneg_iff_of_pos_left (waveNorm_pos ..)] using h
 · rw[rawWave_past (by omega:n<m)]

/-- On the actual caps the unnormalized angular factor is monotone in its
cosine. Thus each interval bin needs a single real harmonic endpoint, not
a sampled continuous maximum or a separate seed for each degree. -/
theorem raw_mono {m n:ℕ}(m0:60≤m)(n0:n≤953):
 MonotoneOn (rawWave m n) (Ici (4993/5000:ℝ)):=by
 apply monotoneOn_of_deriv_nonneg (convex_Ici _)
 · exact (derivative^[m] (realLegendre n)).continuous.continuousOn
 · intro z _;exact (derivative^[m] (realLegendre n)).differentiableAt.differentiableWithinAt
 · intro z hz
   have p:4993/5000≤z := by exact interior_subset hz
   have df:= (derivative^[m] (realLegendre n)).hasDerivAt z
   change 0≤deriv (fun t=> (derivative^[m] (realLegendre n)).eval t) z
   rw[df.deriv]
   simpa only[rawWave,Function.iterate_succ_apply'] using nonnegative (m:=m+1) (n:=n) (by omega) n0 p

#print axioms off_cap
#print axioms raw_mono
end
end SphericalDesigns.Polar.Forbidden
