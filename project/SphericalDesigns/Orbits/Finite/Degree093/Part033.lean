import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows289 : Fast.Chunk cfg 289 3 :=
  Fast.Band.valid (r:=7) (k:=6) (s:=2) (by decide +kernel)
theorem rows292 : Fast.Chunk cfg 292 3 :=
  Fast.Band.valid (r:=7) (k:=12) (s:=2) (by decide +kernel)
theorem rows295 : Fast.Chunk cfg 295 3 :=
  Fast.Band.valid (r:=7) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
