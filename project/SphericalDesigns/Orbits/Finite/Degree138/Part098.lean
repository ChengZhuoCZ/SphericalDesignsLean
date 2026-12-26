import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows294 : Fast.Chunk cfg 294 1 :=
  Fast.Band.valid (r:=2) (k:=27) (s:=1) (by decide +kernel)
theorem rows295 : Fast.Chunk cfg 295 1 :=
  Fast.Band.valid (r:=2) (k:=28) (s:=1) (by decide +kernel)
theorem rows296 : Fast.Chunk cfg 296 1 :=
  Fast.Band.valid (r:=2) (k:=29) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
