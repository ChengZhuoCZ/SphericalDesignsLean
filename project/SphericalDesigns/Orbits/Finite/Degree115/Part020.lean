import SphericalDesigns.Orbits.Finite.Degree115.Inputs

namespace SphericalDesigns.Orbits.Degree115
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows231 : Fast.Chunk cfg 231 4 :=
  Fast.Band.valid (r:=4) (k:=48) (s:=2) (by decide +kernel)
theorem rows235 : Fast.Chunk cfg 235 4 :=
  Fast.Band.valid (r:=4) (k:=56) (s:=2) (by decide +kernel)
theorem rows239 : Fast.Chunk cfg 239 4 :=
  Fast.Band.valid (r:=4) (k:=64) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree115
