import SphericalDesigns.Orbits.Finite.Degree081.Inputs

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows271 : Fast.Chunk cfg 271 5 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=2) (by decide +kernel)
theorem rows276 : Fast.Chunk cfg 276 5 :=
  Fast.Band.valid (r:=8) (k:=10) (s:=2) (by decide +kernel)
theorem rows281 : Fast.Chunk cfg 281 5 :=
  Fast.Band.valid (r:=8) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree081
