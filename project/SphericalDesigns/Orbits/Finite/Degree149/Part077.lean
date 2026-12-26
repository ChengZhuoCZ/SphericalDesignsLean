import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows459 : Fast.Chunk cfg 459 2 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=2) (by decide +kernel)
theorem rows461 : Fast.Chunk cfg 461 2 :=
  Fast.Band.valid (r:=8) (k:=4) (s:=2) (by decide +kernel)
theorem rows463 : Fast.Chunk cfg 463 2 :=
  Fast.Band.valid (r:=8) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
