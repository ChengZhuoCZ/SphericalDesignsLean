import SphericalDesigns.Dense.Energy
import SphericalDesigns.MeridionalRepresentation
import SphericalDesigns.PolarRicPhysical

/-! The north-south invariant part of a native spherical channel is
represented at frequencies 2i+p. There is no truncation error. -/
namespace SphericalDesigns.Dense
open Finset Real SphericalDesigns.Polar
open SphericalDesigns.Construction.MeridianFourier (sineParity phi trigSpan polynomial_profile)
noncomputable section
set_option maxHeartbeats 1900000
set_option maxRecDepth 8192

def expand (d p : ℕ) (x : Vec) (θ : ℝ) := dot d x (waveF p θ)
def symm (f : ℝ → ℝ) (θ : ℝ) := (f θ+f (π-θ))/2
def evenBand (k : ℕ) (v : Fin (k+1) → ℝ) := ∀ i, i.val%2 ≠ 0 → v i = 0

variable {n d p m k : ℕ} {f : ℝ → ℝ} {v : Fin (k+1) → ℝ}

lemma parity_eq (m : ℕ) : sineParity m = decide (m%2≠0) := by
  induction m using Nat.twoStepInduction with
  | zero => rfl
  | one => rfl
  | more m ih _ => rw [sineParity,sineParity,Bool.not_not,ih,show (m+2)%2=m%2 by omega]

lemma phi_flip (p j : ℕ) (θ : ℝ) :
    phi (decide (p≠0)) j (π-θ) =
      (if p=0 then (-1:ℝ)^j else -(-1:ℝ)^j) * phi (decide (p≠0)) j θ := by
  unfold phi Construction.MeridianFourier.wave
  push_cast
  rw [mul_sub]
  have cos_nat_mul_pi : cos ((j:ℝ)*π) = (-1:ℝ)^j := by simpa using cos_nat_mul_pi_sub 0 j
  by_cases e : p=0 <;> simp [e,cos_sub,sin_sub,cos_nat_mul_pi,sin_nat_mul_pi]

lemma phi_symm (a : p ≤ 1) (j : ℕ) (θ : ℝ) :
    symm (phi (decide (p≠0)) j) θ =
      if j%2=p then phi (decide (p≠0)) j θ else 0 := by
  have h : (-1:ℝ)^j = (-1:ℝ)^(j%2) := Difference.sign_mod j
  rw [symm,phi_flip,h]
  rcases show p=0 ∨ p=1 by omega with rfl|rfl <;>
    rcases Nat.mod_two_eq_zero_or_one j with q|q <;> norm_num [q]

lemma wave_phi (p j : ℕ) (θ : ℝ) :
    waveF p θ j = phi (decide (p≠0)) ((2*j+p:ℕ):ℤ) θ := by
  simp only [waveF,phi,Construction.MeridianFourier.wave,decide_eq_true_eq]
  by_cases e : p=0 <;> simp [e,freq]

lemma expansion (a : p ≤ 1) (w : ∀ j ≤ n, j%2=p → j/2 < d)
    (t : f ∈ trigSpan (decide (p≠0)) n) :
    ∃ x : Vec, expand d p x = symm f := by
  unfold trigSpan at t
  induction t using Submodule.span_induction with
  | mem y hy =>
    obtain ⟨j,rfl⟩ := hy
    by_cases e : j.val%2 = p
    · refine ⟨fun i => if i=j.val/2 then 1 else 0,?_⟩
      funext θ
      have l := w j.val (by omega) e
      rw [phi_symm a,if_pos e,expand,dot,sum_eq_single_of_mem _ (mem_range.mpr l)]
      · simp only [if_true,one_mul,wave_phi,show 2*(j.val/2)+p = j.val by omega]
      · intro i _ t;simp [t]
    · refine ⟨fun _ => 0,?_⟩
      funext θ;rw [phi_symm a,if_neg e];simp [expand,dot]
  | zero =>
    refine ⟨fun _ => 0,?_⟩
    funext θ;simp [symm,expand,dot]
  | add f g _ _ hf hg =>
    obtain ⟨x,hx⟩ := hf
    obtain ⟨y,hy⟩ := hg
    refine ⟨fun i => x i+y i,?_⟩
    funext θ
    rw [expand,Difference.dot_comm,dot_add,Difference.dot_comm _ x,Difference.dot_comm _ y]
    change expand d p x θ+expand d p y θ = _
    rw [hx,hy];simp only [symm,Pi.add_apply];ring
  | smul c f _ hf =>
    obtain ⟨x,hx⟩ := hf
    refine ⟨fun i => c*x i,?_⟩
    funext θ
    rw [expand,Difference.dot_comm,dot_scale,Difference.dot_comm _ x]
    change c*expand d p x θ = _
    rw [hx];simp only [symm,Pi.smul_apply,smul_eq_mul];ring

lemma radial_parity (m k : ℕ) (θ : ℝ) :
    radialCol m k (π-θ) = (-1:ℝ)^k*radialCol m k θ := by
  simp only [radialCol,actualWave,sin_pi_sub,cos_pi_sub,(RicCert.parity_pair m k _).1]
  ring

lemma evenBand.flip (q : evenBand k v) (m : ℕ) (θ : ℝ) :
    channel m k v (π-θ) = channel m k v θ := by
  unfold channel
  apply sum_congr rfl;intro i _
  by_cases h : i.val%2=0
  · have b : (-1:ℝ)^i.val = 1 := by
      rw [show (-1:ℝ)^i.val=(-1:ℝ)^(i.val%2) from Difference.sign_mod _,h,pow_zero]
    rw [radial_parity,b,one_mul]
  · rw [q i h,zero_mul,zero_mul]

theorem evenBand.expand {D : Data} (q : evenBand k v) (t : m+k < D.L) (e : m%2=D.p) :
    ∃ x, Dense.expand (dim D) D.p x = channel m k v := by
  have h : channel m k v ∈ trigSpan (decide (D.p≠0)) (m+k) := by
    rw [show channel m k v = fun θ => (sin θ)^m*(channelPoly m k v).eval (cos θ)
      from funext (channel_poly m k v),←e,←parity_eq]
    exact polynomial_profile _ _ _ (channel_degree ..)
  obtain ⟨x,hx⟩ := expansion (d:=dim D) (by omega) (by unfold dim;intros;omega) h
  use x;rw [hx]
  funext θ;rw [symm,q.flip];ring

end
end SphericalDesigns.Dense
