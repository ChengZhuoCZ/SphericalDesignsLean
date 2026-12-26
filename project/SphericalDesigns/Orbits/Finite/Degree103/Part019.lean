import SphericalDesigns.Orbits.Finite.Degree103.Inputs

namespace SphericalDesigns.Orbits.Degree103
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows271 : Fast.Chunk cfg 271 5 :=
  Fast.Band.valid (r:=6) (k:=40) (s:=2) (by decide +kernel)
theorem rows276 : Fast.Chunk cfg 276 3 :=
  Fast.Band.valid (r:=6) (k:=50) (s:=2) (by decide +kernel)
theorem rows279 : Fast.Chunk cfg 279 5 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree103
