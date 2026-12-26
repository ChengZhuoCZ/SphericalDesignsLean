import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows315 : Fast.Chunk cfg 315 1 :=
  Fast.Band.valid (r:=2) (k:=50) (s:=1) (by decide +kernel)
theorem rows316 : Fast.Chunk cfg 316 1 :=
  Fast.Band.valid (r:=2) (k:=51) (s:=1) (by decide +kernel)
theorem rows317 : Fast.Chunk cfg 317 1 :=
  Fast.Band.valid (r:=2) (k:=52) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
