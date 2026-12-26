import SphericalDesigns.Aliases.Total

/-! Split the measured residual of the exact cloud, in the
non-zonal real Hilbert space. No restriction on the latitude box
is needed for this Fourier identity. -/
namespace SphericalDesigns.Construction.Aliases
open Real Finset SphericalDesigns.Polar SphericalDesigns.Mask.Tail
open Latitude.PhysicalMass954.BoxCert (sparseSource packRates pack_read complexTest
  observeRows oscDrop toMode readMode ringSourceAll polygonAngle)
noncomputable section
set_option maxHeartbeats 1800000

def principal (t d q : ℕ) (a b : ℝ) := packRates t fun m l =>
  if retained d q m then sparseSource q m (l-m) a b else 0
def polygon (t q : ℕ) (a b : ℝ) :=
  observeRows t fun k : Fin q => scaledRows t (latlon a (polygonAngle q b k))

lemma by_component {t : ℕ} {v w : OscRows t}
    (h : ∀ i m, complexTest v i m = complexTest w i m) : v = w := by
  ext ⟨d,m,b⟩
  cases b
  · exact congrArg Complex.re (h d m)
  · exact congrArg Complex.im (h d m)

lemma observe {t : ℕ} {I : Type*} [Fintype I] (p : I → Sphere2) (d : Fin t) (m : Fin (d.val+1)) :
    complexTest (observeRows t (fun i => scaledRows t (p i))) d m =
      ∑ i, measuredMode (m.val+1) (d.val+1-(m.val+1)) (p i) := by
  have eq (x : FullRows t) : complexTest (oscDrop t x) d m = toMode t d m x := by
    rw [readMode];rfl
  rw [observeRows,eq,map_sum]
  exact sum_congr rfl (fun i _ => complexRead t d m (p i))

lemma polygon_eq (t d q : ℕ) (a b : ℝ) :
    polygon t q a b = principal t d q a b + residual t d q a b := by
  apply by_component
  intro j m
  have add (x y : OscRows t) : complexTest (x+y) j m =
      complexTest x j m + complexTest y j m := by apply Complex.ext <;> rfl
  rw [polygon,observe,ringSourceAll,add,principal,residual,pack_read,pack_read,tail]
  split <;> simp

def mainAt (L n : ℕ) (i : Fin 26) (X Y : ℕ → ℝ) (j : ℕ) (e : Bool) :=
  principal (L-1) (levelN n j) (count L n i j e) (θ L n i X Y j e) (shift n j e)
def main (L n : ℕ) (i : Fin 26) (X Y : ℕ → ℝ) :=
  ∑ j ∈ range n, (mainAt L n i X Y j true + mainAt L n i X Y j false)
def initial (L n : ℕ) (i : Fin 26) (X Y : ℕ → ℝ) :=
  observeRows (L-1) (fun w => scaledRows (L-1) (Counts.seed L n i X Y w))

theorem split_initial (L n : ℕ) (i : Fin 26) (X Y : ℕ → ℝ) :
    initial L n i X Y = main L n i X Y + other L n i X Y := by
  rw [initial,observeRows,Fintype.sum_sigma,map_sum,main,other,←sum_add_distrib,
    ←Fin.sum_univ_eq_sum_range]
  refine sum_congr rfl fun j _ => ?_
  rw [Fintype.sum_sum_type,map_add,add_add_add_comm]
  apply congrArg₂ (·+·)
  · exact polygon_eq (L-1) (levelN n j) (count L n i j true) (θ L n i X Y j true) (shift n j true)
  · exact polygon_eq (L-1) (levelN n j) (count L n i j false) (θ L n i X Y j false) (shift n j false)

end
end SphericalDesigns.Construction.Aliases

