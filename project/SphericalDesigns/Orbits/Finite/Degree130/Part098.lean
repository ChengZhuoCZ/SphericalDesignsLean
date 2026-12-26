import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows294 : Fast.Chunk cfg 294 1 :=
  Fast.Band.valid (r:=2) (k:=43) (s:=1) (by decide +kernel)
theorem rows295 : Fast.Chunk cfg 295 1 :=
  Fast.Band.valid (r:=2) (k:=44) (s:=1) (by decide +kernel)
theorem rows296 : Fast.Chunk cfg 296 1 :=
  Fast.Band.valid (r:=2) (k:=45) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
