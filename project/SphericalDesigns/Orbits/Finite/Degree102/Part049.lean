import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows292 : Fast.Chunk cfg 292 2 :=
  Fast.Band.valid (r:=3) (k:=8) (s:=1) (by decide +kernel)
theorem rows294 : Fast.Chunk cfg 294 2 :=
  Fast.Band.valid (r:=3) (k:=10) (s:=1) (by decide +kernel)
theorem rows296 : Fast.Chunk cfg 296 2 :=
  Fast.Band.valid (r:=3) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102
