import SphericalDesigns.Interval.WaveBoxes
open Polynomial
open scoped Polynomial BigOperators
namespace SphericalDesigns.Polar
open SphereCert.Support
noncomputable section
def eigInv (m k : ℕ) : ℝ := 1/Real.sqrt (((m:ℝ)+k)*((m:ℝ)+k+1))
def radialCol (m k : ℕ) (θ : ℝ) : ℝ := actualWave m k (Real.sin θ) (Real.cos θ)*eigInv m k
def eastCol (m k : ℕ) (θ : ℝ) : ℝ := (m:ℝ)*radialCol m k θ/Real.sin θ
def northCol (m k : ℕ) (θ : ℝ) : ℝ := deriv (radialCol m k) θ

lemma east_diag (m : ℕ) (θ : ℝ) (h : Real.sin θ ≠ 0) :
    eastCol m 0 θ = (m:ℝ)*(∏ j ∈ Finset.range m, ds j)*
      Real.sin θ^(m-1)/Real.sqrt ((m:ℝ)*(m+1)) := by
  cases m with
  | zero => simp [eastCol]
  | succ m =>
    unfold eastCol radialCol
    rw [actual_seed_diagonal]
    apply (div_eq_iff h).mpr
    simp [eigInv, pow_succ, div_eq_mul_inv];ring

lemma north_step (m k : ℕ) (θ : ℝ) (hs : Real.sin θ ≠ 0) :
    northCol m (k+1) θ =
    ((((m:ℝ)+k+1)*Real.cos θ*actualWave m (k+1) (Real.sin θ) (Real.cos θ) -
       derivativeRatio m k * actualWave m k (Real.sin θ) (Real.cos θ))*
       eigInv m (k+1))/Real.sin θ := by
  unfold northCol radialCol
  rw [((actual_meridian_column m k θ hs).mul_const _).deriv];ring

lemma north_diag (m : ℕ) (θ : ℝ) (hs : Real.sin θ ≠ 0) :
    northCol m 0 θ = (m:ℝ)*Real.cos θ*radialCol m 0 θ/Real.sin θ := by
  have f : radialCol m 0 = fun x => ((∏ j ∈ Finset.range m, ds j) * (Real.sin x)^m)*eigInv m 0 := by
    funext; simp [radialCol,actual_seed_diagonal]
  have hd := ((((Real.hasDerivAt_sin θ).pow m).const_mul (∏ j ∈ Finset.range m, ds j)).mul_const (eigInv m 0)).deriv
  simp only [Pi.pow_apply] at hd
  rw [northCol, f, hd]
  apply (eq_div_iff hs).mpr
  linear_combination (∏ j ∈ Finset.range m, ds j)*Real.cos θ*eigInv m 0*(spow_diff m (Real.sin θ))

end

def eigInvB (S m k : ℕ) := rootRat S 1 ((m+k)*(m+k+1))
def derRatioB (S m k : ℕ) := rootRat S ((k+1)*(2*m+k+1)*(2*(m+k)+3)) (2*(m+k)+1)

lemma eigInvB_sound (S m k : ℕ) (hn : 0<m+k) :
    (eigInvB S m k).Holds S (eigInv m k) := by
  simpa [eigInvB,eigInv,one_div,←Real.sqrt_inv] using rootRat_sound S 1 ((m+k)*(m+k+1)) (by positivity)

lemma derRatioB_sound (S m k : ℕ) :
    (derRatioB S m k).Holds S (derivativeRatio m k) := by
  simpa [derRatioB,derivativeRatio] using rootRat_sound S ((k+1)*(2*m+k+1)*(2*(m+k)+3))
    (2*(m+k)+1) (by positivity)

def northInitB (S m : ℕ) (s x : ZBox) : ZBox :=
    mulOut S (mulOut S (intMulB (mulOut S x (baseB S m s)) m) (eigInvB S m 0)) (invPosB S s)
def northNextB (S m k : ℕ) (s x : ZBox) (uv : ZBox×ZBox) : ZBox :=
    mulOut S (mulOut S (plusB (intMulB (mulOut S x uv.2) (m+k+1:ℕ))
       (negB (mulOut S (derRatioB S m k) uv.1))) (eigInvB S m (k+1))) (invPosB S s)
def eastB (S m k : ℕ) (s wave : ZBox) : ZBox :=
    intMulB (mulOut S (mulOut S wave (eigInvB S m k)) (invPosB S s)) m

lemma eastB_sound {S m k : ℕ} (hS : 0<S) (hk : 0<m+k) (θ : ℝ) {s wave:ZBox}
    (hs : s.Holds S (Real.sin θ)) (hpos : 0<s.lo)
    (hw : wave.Holds S (actualWave m k (Real.sin θ) (Real.cos θ))) :
    (eastB S m k s wave).Holds S (eastCol m k θ) := by
  have hn : (0:ℤ)<S := by exact_mod_cast hS
  have h := intMulB_sound (m:ℤ) (mulOut_sound hn (mulOut_sound hn hw (eigInvB_sound S m k hk))
    (invPosB_sound hn hpos hs))
  convert h using 1 <;> unfold eastCol radialCol <;> push_cast <;> ring

lemma northNextB_sound {S m k : ℕ} (hS : 0<S) (θ : ℝ) {s x:ZBox} {uv:ZBox×ZBox}
    (hs : s.Holds S (Real.sin θ)) (hpos : 0<s.lo) (hx : x.Holds S (Real.cos θ))
    (h1 : uv.1.Holds S (actualWave m k (Real.sin θ) (Real.cos θ)))
    (h2 : uv.2.Holds S (actualWave m (k+1) (Real.sin θ) (Real.cos θ))) :
    (northNextB S m k s x uv).Holds S (northCol m (k+1) θ) := by
  have hn : (0:ℤ)<S := by exact_mod_cast hS
  have hsin : Real.sin θ≠0 := by
    intro h
    have hl := hs.1
    rw [h,mul_zero] at hl
    have al : (0:ℝ)<s.lo := by exact_mod_cast hpos
    exact al.not_ge hl
  rw [north_step m k θ hsin]
  have hh := mulOut_sound hn (mulOut_sound hn (plusB_sound
    (intMulB_sound (m+k+1:ℕ) (mulOut_sound hn hx h2))
    (negB_sound (mulOut_sound hn (derRatioB_sound S m k) h1))) (eigInvB_sound S m (k+1) (by omega)))
    (invPosB_sound hn hpos hs)
  convert hh using 1 <;> push_cast <;> ring

lemma northInitB_sound {S m : ℕ} (hS : 0<S) (hm : 0<m) (θ : ℝ) {s x:ZBox}
    (hs : s.Holds S (Real.sin θ)) (hpos : 0<s.lo) (hx : x.Holds S (Real.cos θ)) :
    (northInitB S m s x).Holds S (northCol m 0 θ) := by
  have hn : (0:ℤ)<S := by exact_mod_cast hS
  have hl := hs.1
  have hsin : Real.sin θ≠0 := by
    intro h;rw [h,mul_zero] at hl
    exact (show (0:ℝ)<s.lo by exact_mod_cast hpos).not_ge hl
  have hb : (baseB S m s).Holds S (actualWave m 0 (Real.sin θ) (Real.cos θ)) := by
    rw [actual_seed_diagonal];exact mulOut_sound hn (diagB_sound hS _) (powB_sound hn hs m)
  have hh := mulOut_sound hn (mulOut_sound hn (intMulB_sound (m:ℤ) (mulOut_sound hn hx hb))
    (eigInvB_sound S m 0 (by omega))) (invPosB_sound hn hpos hs)
  rw [north_diag _ _ hsin]
  convert hh using 1 <;> unfold radialCol <;> push_cast <;> ring

def angleSinB (S d : ℕ) (a : ZBox) : ZBox :=
  padOne (polyBox S a (fun j => (trigSigns j).1) d)
def angleCosB (S d : ℕ) (a : ZBox) : ZBox :=
  padOne (polyBox S a (fun j => (trigSigns j).2) d)

def tangentPairB (S d m k : ℕ) (a : ZBox) : ZBox × ZBox :=
  let s := angleSinB S d a
  let x := angleCosB S d a
  match k with
  | 0 => (northInitB S m s x,eastB S m 0 s (baseB S m s))
  | k+1 =>
    let uv := wavePairB S m s x k
    (northNextB S m k s x uv,eastB S m (k+1) s uv.2)

/-- At every positive degree and every order, convert *only* integer angle
and Taylor-precision bounds into both of the actual differentiated normalized
spherical-harmonic columns. These are not certificates for a sampled matrix
until the target scaled entries are checked against the resulting intervals. -/
theorem tangentPairB_sound {S d m k : ℕ} (hS : 0<S) (hmk : 0<m+k)
    {a:ZBox} {θ:ℝ} (ha : a.Holds S θ) (hp : 0<θ) (h4 : θ≤4)
    (hcut : 4^(d+1)*S≤(d+1).factorial) (hspos : 0<(angleSinB S d a).lo) :
    ((tangentPairB S d m k a).1).Holds S (northCol m k θ) ∧
      ((tangentPairB S d m k a).2).Holds S (eastCol m k θ) := by
  obtain ⟨hs,hx⟩:=verifiedTrig hS ha hp h4 hcut
  cases k with
  | zero =>
    apply And.intro (northInitB_sound hS (by omega) θ hs hspos hx)
    apply eastB_sound hS hmk θ hs hspos
    rw [actual_seed_diagonal]
    exact mulOut_sound (by exact_mod_cast hS) (diagB_sound hS _) (powB_sound (by exact_mod_cast hS) hs m)
  | succ k =>
    obtain ⟨hu,hv⟩:=wavePairB_sound hS m hs hx k
    exact ⟨northNextB_sound hS θ hs hspos hx hu hv,eastB_sound hS hmk θ hs hspos hv⟩

end SphericalDesigns.Polar
