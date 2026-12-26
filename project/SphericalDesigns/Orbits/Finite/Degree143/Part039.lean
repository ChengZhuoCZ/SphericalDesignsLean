import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows233 : Fast.Chunk cfg 233 2 :=
  Fast.Band.valid (r:=3) (k:=60) (s:=2) (by decide +kernel)
theorem rows235 : Fast.Chunk cfg 235 2 :=
  Fast.Band.valid (r:=3) (k:=64) (s:=2) (by decide +kernel)
theorem rows237 : Fast.Chunk cfg 237 2 :=
  Fast.Band.valid (r:=3) (k:=68) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143
