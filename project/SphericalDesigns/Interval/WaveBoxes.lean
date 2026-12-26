import SphericalDesigns.WaveSeed
import SphericalDesigns.TangentColumns
import Mathlib.Data.Nat.Sqrt
open scoped BigOperators
namespace SphereCert.Support

def rootRat (S p q : ℕ) : ZBox :=
  let a := (S^2*p/q).sqrt
  ⟨a, (a+1:ℕ)⟩

theorem rootRat_sound (S p q : ℕ) (hq:0<q) : (rootRat S p q).Holds S (Real.sqrt ((p:ℝ)/q)) := by
  let a := (S^2*p/q).sqrt
  have hl : a^2*q ≤ S^2*p := (Nat.le_div_iff_mul_le hq).mp (Nat.sqrt_le' _)
  have hh : S^2*p ≤ (a+1)^2*q := (Nat.div_lt_iff_lt_mul hq).mp (Nat.lt_succ_sqrt' _) |>.le
  simpa [rootRat, a, ZBox.Holds] using sqrtRange hq hl hh

end SphereCert.Support
namespace SphericalDesigns.Polar
open SphereCert.Support
/-- Exact nonnegative integer quantities in the Jacobi coefficient at
degree m+k+1. This factorization does not use natural-number subtraction. -/
def offNum (m k : ℕ) : ℕ := (k+1)*(2*m+k+1)
def offDen (m k : ℕ) : ℕ := (2*(m+k)+1)*(2*(m+k)+3)
def offB (S m k : ℕ) := rootRat S (offNum m k) (offDen m k)
def invOffB (S m k : ℕ) := rootRat S (offDen m k) (offNum m k)

lemma offB_sound (S m k : ℕ) : (offB S m k).Holds S (waveOff m k) := by
  simpa [offB,offNum,offDen,waveOff] using rootRat_sound S (offNum m k) (offDen m k)
    (by unfold offDen;positivity)

lemma invOffB_sound (S m k : ℕ) : (invOffB S m k).Holds S (1/waveOff m k) := by
  simpa [invOffB,offNum,offDen,waveOff,←Real.sqrt_inv,one_div,inv_div] using
      rootRat_sound S (offDen m k) (offNum m k) (by unfold offNum;positivity)

def diagB (S : ℕ) : ℕ → ZBox
  | 0 => ⟨S,S⟩
  | m+1 => mulOut S (diagB S m) (rootRat S (2*m+3) (2*m+2))

lemma diagB_sound {S : ℕ} (hS : 0<S) (m : ℕ) : (diagB S m).Holds S (∏ j ∈ Finset.range m, ds j) := by
  induction m with
  | zero => simp [diagB,ZBox.Holds]
  | succ m ih =>
    rw [Finset.prod_range_succ]
    apply mulOut_sound (by exact_mod_cast hS) ih
    simpa [ds] using rootRat_sound S (2*m+3) (2*m+2) (by omega)

def baseB (S m : ℕ) (s : ZBox) : ZBox := mulOut S (diagB S m) (powB S s m)
def nextB (S m : ℕ) (s x : ZBox) : ZBox :=
  mulOut S (mulOut S x (baseB S m s)) (invOffB S m 0)

def wavePairB (S m : ℕ) (s x : ZBox) (k : ℕ) : ZBox×ZBox :=
  evalWaves S (fun j => invOffB S m (j+1)) (fun j => mulOut S (offB S m j) (invOffB S m (j+1)))
     x (baseB S m s) (nextB S m s x) k

/-- Deterministic real-wave interval program: period-angle inputs only.
All Jacobi coefficients, diagonal normalization and both seeds are derived;
there is no floating record or asserted normalization among its hypotheses. -/
theorem wavePairB_sound {S : ℕ} (hS : 0<S) (m : ℕ) {sinB cosB : ZBox} {s x : ℝ}
    (hs : sinB.Holds S s) (hx : cosB.Holds S x) (k : ℕ) :
    ((wavePairB S m sinB cosB k).1).Holds S (actualWave m k s x) ∧
    ((wavePairB S m sinB cosB k).2).Holds S (actualWave m (k+1) s x) := by
  have hS' : (0:ℤ)<S := by exact_mod_cast hS
  have hbase : (baseB S m sinB).Holds S (actualWave m 0 s x) := by
    rw [actual_seed_diagonal];exact mulOut_sound hS' (diagB_sound hS _) (powB_sound hS' hs m)
  have hnext : (nextB S m sinB cosB).Holds S (actualWave m 1 s x) := by
    rw [actual_seed_next,div_eq_mul_inv]; simpa only [one_div] using
      mulOut_sound hS' (mulOut_sound hS' hx hbase) (invOffB_sound S m 0)
  apply interval_encloses_actual_waves hS' m s x _ _ _ _ _ hx (fun j => invOffB_sound S m (j+1)) _ hbase hnext
  intro j
  simpa only [div_eq_mul_inv,one_mul] using mulOut_sound hS' (offB_sound S m j) (invOffB_sound S m (j+1))

end SphericalDesigns.Polar
