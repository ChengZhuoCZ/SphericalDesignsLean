import SphericalDesigns.LatitudeIntegral
open Real MeasureTheory
open scoped Interval
namespace SphericalDesigns.Grid
noncomputable section

def Dsource (n:ℕ) (k:ℤ) (e A ux c:ℝ):ℝ:=
  c/2*((A-ux)*Scoef n (1+k)+(A+ux)*Scoef n (1-k))-1/(2*(e^2-((k:ℝ)*e)^2))

/-- True even-frequency discrepancy of an unrounded point family, for
every k in the paper's actual band, prior to the Newton corrections. -/
theorem actual_even_discrepancy (n:ℕ) (k:ℤ) (L A X c:ℝ) (hL:L≠0)
    (hk:Even k) (bp:|1+k|<2*(n:ℤ)+1) (bm:|1-k|<2*(n:ℤ)+1):
  preliminary n k A X c-L^2*((∫ θ:ℝ in 0..π,sin θ*cos ((k:ℝ)*θ))/2)=
    2*Dsource n k (1/L) A X c :=by
  rw[preliminary_even _ hk _ _ _ bp bm,cos_latitude_even hk,Dsource]
  obtain ⟨j,hj⟩:=hk
  have u:1+(k:ℝ)≠0:=by exact_mod_cast (show (1:ℤ)+k≠0 by omega)
  have v:1-(k:ℝ)≠0:=by exact_mod_cast (show (1:ℤ)-k≠0 by omega)
  have z:1-(k:ℝ)^2≠0:=by rw[show 1-(k:ℝ)^2=(1+k)*(1-k) by ring];exact mul_ne_zero u v
  have w:(1/L)^2-((k:ℝ)*(1/L))^2=(1-k^2)/L^2:=by ring
  rw[w]
  field_simp
  <;>ring

/-- Cancellation of simple pole residue by the specific preliminary X*
at u=e, and hence by reflection at u=-e. -/
theorem cancel_residue (C' H r e:ℝ) (he:e≠0) (hH:H≠0) (hc:cos (r*e)≠0):
  let X:=(2*H/(e*cos (r*e))-C')/e
  cos (r*e)*(C'+e*X)/(8*H)-1/(4*e)=0:=by
  dsimp only
  field_simp [hc,he,hH]
  <;>ring
end
end SphericalDesigns.Grid
