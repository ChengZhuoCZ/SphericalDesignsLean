import SphericalDesigns.Orbits.Finite.Degree115.Inputs

namespace SphericalDesigns.Orbits.Degree115
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows311 : Fast.Chunk cfg 311 4 :=
  Fast.Band.valid (r:=6) (k:=48) (s:=2) (by decide +kernel)
theorem rows315 : Fast.Chunk cfg 315 4 :=
  Fast.Band.valid (r:=6) (k:=56) (s:=2) (by decide +kernel)
theorem rows319 : Fast.Chunk cfg 319 2 :=
  Fast.Band.valid (r:=6) (k:=64) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree115
