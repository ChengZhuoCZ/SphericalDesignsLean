import SphericalDesigns.Orbits.Finite.Degree115.Inputs

namespace SphericalDesigns.Orbits.Degree115
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows321 : Fast.Chunk cfg 321 4 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=2) (by decide +kernel)
theorem rows325 : Fast.Chunk cfg 325 4 :=
  Fast.Band.valid (r:=7) (k:=8) (s:=2) (by decide +kernel)
theorem rows329 : Fast.Chunk cfg 329 4 :=
  Fast.Band.valid (r:=7) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree115
