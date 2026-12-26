import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows459 : Fast.Chunk cfg 459 2 :=
  Fast.Band.valid (r:=4) (k:=48) (s:=1) (by decide +kernel)
theorem rows461 : Fast.Chunk cfg 461 2 :=
  Fast.Band.valid (r:=4) (k:=50) (s:=1) (by decide +kernel)
theorem rows463 : Fast.Chunk cfg 463 2 :=
  Fast.Band.valid (r:=4) (k:=52) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
