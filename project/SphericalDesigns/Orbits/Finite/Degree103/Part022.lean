import SphericalDesigns.Orbits.Finite.Degree103.Inputs

namespace SphericalDesigns.Orbits.Degree103
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows313 : Fast.Chunk cfg 313 5 :=
  Fast.Band.valid (r:=8) (k:=20) (s:=2) (by decide +kernel)
theorem rows318 : Fast.Chunk cfg 318 5 :=
  Fast.Band.valid (r:=8) (k:=30) (s:=2) (by decide +kernel)
theorem rows323 : Fast.Chunk cfg 323 5 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree103
