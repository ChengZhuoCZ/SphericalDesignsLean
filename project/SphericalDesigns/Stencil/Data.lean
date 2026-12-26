import SphericalDesigns.Stencil.Input
import SphericalDesigns.Enclosure.Literal
import SphericalDesigns.VerifiedDot.ZWord

/-! Word format for a length-512 vector of complex input samples.
The integer lanes have 56 magnitude bits and scale 10^14. -/
namespace SphericalDesigns.Construction.Stencil
open Real SphereCert.Support BoxFFT SphericalDesigns.VerifiedDot
noncomputable section
set_option maxHeartbeats 1200000
set_option maxRecDepth 65536

structure Stream where
  re : ℕ
  im : ℕ

def raw (X j : ℕ) := signedLane 160 56 X j
def scalar (X j : ℕ) := (raw X j:ℝ)/10^14
def Stream.value (w : Stream) (j : ℕ) : ℂ := ⟨scalar w.re j,scalar w.im j⟩

def within (D : ℤ) (j : ℕ) (a : ZBox) (X : ℕ) : Bool :=
  let m := raw X j*1000000
  decide (m-D ≤ a.lo ∧ a.hi ≤ m+D)
def close (D : ℤ) (j : ℕ) (a : Box) (X : Stream) : Bool :=
  within D j a.re X.re && within D j a.im X.im

lemma coord {D : ℤ} {j : ℕ} {a : ZBox} {X : ℕ} {x : ℝ}
    (v : a.Holds B x) (p : within D j a X = true) :
    |x-scalar X j| ≤ D/10^20 := by
  have e := of_decide_eq_true (show decide (_ ∧ _) = true from p)
  change raw X j*1000000-D ≤ a.lo ∧ a.hi ≤ raw X j*1000000+D at e
  have h : (raw X j:ℝ)*1000000-D ≤ a.lo := by exact_mod_cast e.1
  have u : (a.hi:ℝ) ≤ (raw X j:ℝ)*1000000+D := by exact_mod_cast e.2
  unfold ZBox.Holds at v
  norm_num only [B,precision,Int.cast_natCast,Nat.cast_pow,Nat.cast_ofNat] at v
  rw [scalar,abs_le]
  constructor <;> linarith only [h,u,v.1,v.2]

lemma near {D : ℤ} {j : ℕ} {a : Box} {X : Stream} {x : ℂ}
    (v : Holds B a x) (p : close D j a X = true) :
    ‖x-X.value j‖ ≤ 2*(D:ℝ)/10^20 := by
  simp only [close,Bool.and_eq_true] at p
  obtain ⟨h,k⟩ := p
  apply (Complex.norm_le_abs_re_add_abs_im _).trans
  change |x.re-scalar X.re j| + |x.im-scalar X.im j| ≤ _
  linarith only [coord v.1 h,coord v.2 k]

lemma scalar_bound (X j : ℕ) : |scalar X j| ≤ 721 := by
  have h : |(raw X j:ℝ)| ≤ 2^56 := by exact_mod_cast signedLane_bound 160 56 X j
  rw [scalar,abs_div,abs_of_pos (show 0 < (10:ℝ)^14 by positivity),div_le_iff₀ (by positivity)]
  linarith only [h]

lemma stream_bound (X : Stream) (j : ℕ) : ‖X.value j‖ ≤ 1442 := by
  apply (Complex.norm_le_abs_re_add_abs_im _).trans
  exact (add_le_add (scalar_bound X.re j) (scalar_bound X.im j)).trans (by norm_num)

abbrev Data := Kind → Bool → ℕ → Stream
def point (F : Data) (j : ℕ) (l : Kind) :=
  ∀ s : Bool, ∀ r : Fin 4, close 10000000 j (input l s r.val j) (F l s r.val) = true
instance (F : Data) (j : ℕ) (l : Kind) : Decidable (point F j l) := by unfold point;infer_instance

def row (F : Data) (j : ℕ) := point F j .mass ∧ point F j .pulse ∧
  (∀ c : Bool, point F j (.exterior c)) ∧ (∀ k : Fin 15, point F j (.power k))
instance (F : Data) (j : ℕ) : Decidable (row F j) := by unfold row;infer_instance

def Range (F : Data) (b n : ℕ) := ∀ j < n, row F (b+j)
lemma part {F : Data} {b n : ℕ} (h : ∀ j : Fin n, row F (b+j.val)) : Range F b n :=
  fun j hj => h ⟨j,hj⟩
lemma append {F : Data} {b m n : ℕ} (h : Range F b m) (g : Range F (b+m) n) :
    Range F b (m+n) := by
  intro j hj
  by_cases u : j < m
  · exact h j u
  rw [show b+j=b+m+(j-m) by omega]
  exact g (j-m) (by omega)

lemma data_ok {F : Data} (h : Range F 0 512) (l : Kind) (s : Bool) (r : ℕ)
    (hr : r < 4) {j : ℕ} (hj : j < 512) :
    ‖sample l s r j - (F l s r).value j‖ ≤ 2/10^13 := by
  have a := h j hj
  rw [zero_add] at a
  have q : point F j l := by
    cases l with
    | mass => exact a.1
    | pulse => exact a.2.1
    | exterior c => exact a.2.2.1 c
    | power k => exact a.2.2.2 k
  exact (near (input_ok _ _ _ hj) (q s ⟨r,hr⟩)).trans (by norm_num)

end
end SphericalDesigns.Construction.Stencil
