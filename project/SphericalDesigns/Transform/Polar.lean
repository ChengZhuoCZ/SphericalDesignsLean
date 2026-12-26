import SphericalDesigns.Transform.Polynomial
import SphericalDesigns.Transform.All

namespace SphericalDesigns.Construction.Transform
open Real Finset Stencil Latitude Kernel Operator Bridge SphericalDesigns.Wind
noncomputable section
set_option maxHeartbeats 1400000
set_option maxRecDepth 65536
variable {L n : ℕ} {i : Fin 26} {k : ℤ}

lemma polar (g : Counts.Grid L n i) (big : 1000 ≤ L) (hi : i.val < 25) (s : Bool)
    (q : |k| ≤ 128) {X : Deficit.Data} (h : Deficit.Span X 0 512) {Y : Wide}
    (v : PolarRows Y X) :
    |(physCoeff (polarFn L n s) k).re -
      (1/sin (ratio L n/2))*value (Y (Deficit.zone i) s) k| ≤ 41/10^5 := by
  let a := 1/sin (ratio L n/2)
  let u := fun j => Deficit.raw L n s (grid j)
  have w := (polar_tail g s).approx (polar_cont g s) ((polar_series g).absSum s) q
  have e : dft (fun j => blendF (polarFn L n s) (grid j)) k = a*dft u k := by
    rw [←dft_scale]
    apply dft_congr
    exact fun j hj => Deficit.simplified g s (abs_le.mp (range_grid hj))
  rw [e] at w
  have z : |a| ≤ 2 := by
    have p := (params g).2.2.2
    have t : 0 < sin (ratio L n/2) := by linarith
    rw [abs_of_pos (by dsimp [a];positivity)]
    exact (div_le_iff₀ t).mpr (by linarith)
  have b := rounded_error (v (Deficit.zone i) s) q (passed q)
    (v:=u) (fun _ hj => Deficit.data_ok g big hi h s hj)
  refine (abs_sub_le _ _ _).trans ((add_le_add w ?_).trans
    (show err polarCap + 2*(2/10^4 + 31/10^12) ≤ 41/10^5 by linarith only [err_polar]))
  rw [←mul_sub,abs_mul]
  exact mul_le_mul z b (abs_nonneg _) (by norm_num)

end
end SphericalDesigns.Construction.Transform
