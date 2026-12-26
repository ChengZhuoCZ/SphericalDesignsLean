import SphericalDesigns.Projector.Test

namespace SphericalDesigns.Construction.Projector
set_option maxHeartbeats 1600000
set_option maxRecDepth 65536

def tag (m : ℕ) : Goal :=
  if m < 256 then .exterior (decide (128 ≤ m)) ⟨m%128,by omega⟩
  else if m = 256 then .pulse
  else .inner (decide (385 ≤ m)) ⟨(m-257)%128,by omega⟩

def Here (i : Fin 26) (T : Bank) (W : Limits) (k : ℕ) :=
  ∃ q, Accept i T W (tag k) q
def Good (i : Fin 26) (T : Bank) (W : Limits) (a n : ℕ) :=
  ∀ k < n, Here i T W (a+k)

variable {i : Fin 26} {T : Bank} {W : Limits} {a m n : ℕ}

lemma two (l : Good i T W a m) (r : Good i T W (a+m) n) :
    Good i T W a (m+n) := by
  intro k u
  by_cases h : k < m
  · exact l k h
  simpa only [show a+m+(k-m)=a+k by omega] using r (k-m) (by omega)

lemma next (l : Here i T W a) (r : Good i T W (a+1) n) :
    Good i T W a (n+1) := by
  rintro (_|k) u
  · exact l
  simpa only [show a+1+k=a+(k+1) by omega] using r k (by omega)

lemma last (l : Here i T W a) : Good i T W a 1 := by
  intro k u
  rw [show k=0 by omega,add_zero];exact l

theorem placed (ok : Good i T W 0 513) : Placed i T W := by
  have a (g : Goal) (u : ℕ) (d : u < 513) (e : tag u = g) : ∃ q, Accept i T W g q := by
    subst g
    rw [←zero_add u]
    exact ok u d
  intro g
  cases g with
  | pulse => exact a _ 256 (by decide) rfl
  | exterior b p =>
    cases b
    · refine a _ p.val (by omega) ?_
      simp [tag,show p.val<256 by omega,show ¬128 ≤ p.val by omega,Nat.mod_eq_of_lt p.isLt]
    · refine a _ (128+p.val) (by omega) ?_
      simp [tag,show 128+p.val<256 by omega,Nat.mod_eq_of_lt p.isLt]
  | inner b p =>
    cases b
    · refine a _ (257+p.val) (by omega) ?_
      simp [tag,show ¬257+p.val<256 by omega,show 257+p.val≠256 by omega,
        show ¬385 ≤ 257+p.val by omega,Nat.mod_eq_of_lt p.isLt]
    · refine a _ (385+p.val) (by omega) ?_
      simp [tag,show ¬385+p.val<256 by omega,show 385+p.val≠256 by omega,
        show 385+p.val-257=128+p.val by omega,Nat.mod_eq_of_lt p.isLt]

end SphericalDesigns.Construction.Projector
