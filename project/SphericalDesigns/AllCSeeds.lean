import SphericalDesigns.SeedCardinality
import SphericalDesigns.Interval.CanonicalGeometryC
namespace SphericalDesigns.Polar
open SphereCert.Geometry
noncomputable section
/-- The archived original configurations, labelled with exactly the manuscript's
number of sites, as genuine points of S². This definition does not apply the
nonlinear correction or claim they already integrate harmonics. -/
def originalCSeed (t:ℕ)(lo:301≤t)(hi:t≤999): Fin ((t+1)^2)→Sphere2 :=
  labelledSeed (canonical_verified lo hi)
theorem all_C_seed_separation (t:ℕ)(lo:301≤t)(hi:t≤999){i j:Fin ((t+1)^2)}(ne:i≠j):
   2*((21:ℝ)/200/((t+1:ℕ):ℝ))<dist (originalCSeed t lo hi i) (originalCSeed t lo hi j) :=
  labelled_seed_separated (canonical_verified lo hi) ne
theorem all_C_distinct_seeds (t:ℕ)(lo:301≤t)(hi:t≤999):Function.Injective (originalCSeed t lo hi):=by
  intro i j h;by_contra ne
  have b:=all_C_seed_separation t lo hi ne
  rw[h,dist_self] at b
  have n:0<2*((21:ℝ)/200/((t+1:ℕ):ℝ)):=by positivity
  linarith
end
end SphericalDesigns.Polar
