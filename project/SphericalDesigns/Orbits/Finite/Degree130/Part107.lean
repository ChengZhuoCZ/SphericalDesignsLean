import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows321 : Fast.Chunk cfg 321 1 :=
  Fast.Band.valid (r:=2) (k:=70) (s:=1) (by decide +kernel)
theorem rows322 : Fast.Chunk cfg 322 1 :=
  Fast.Band.valid (r:=2) (k:=71) (s:=1) (by decide +kernel)
theorem rows323 : Fast.Chunk cfg 323 1 :=
  Fast.Band.valid (r:=2) (k:=72) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
