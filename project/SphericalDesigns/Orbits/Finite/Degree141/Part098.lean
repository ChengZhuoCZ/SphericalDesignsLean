import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows294 : Fast.Chunk cfg 294 1 :=
  Fast.Band.valid (r:=4) (k:=46) (s:=2) (by decide +kernel)
theorem rows295 : Fast.Chunk cfg 295 1 :=
  Fast.Band.valid (r:=4) (k:=48) (s:=2) (by decide +kernel)
theorem rows296 : Fast.Chunk cfg 296 1 :=
  Fast.Band.valid (r:=4) (k:=50) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
