import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows461 : Fast.Chunk cfg 461 2 :=
  Fast.Band.valid (r:=7) (k:=84) (s:=2) (by decide +kernel)
theorem rows463 : Fast.Chunk cfg 463 2 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=2) (by decide +kernel)
theorem rows465 : Fast.Chunk cfg 465 2 :=
  Fast.Band.valid (r:=8) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143
