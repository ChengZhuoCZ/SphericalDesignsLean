import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows285 : Fast.Chunk cfg 285 1 :=
  Fast.Band.valid (r:=4) (k:=60) (s:=2) (by decide +kernel)
theorem rows286 : Fast.Chunk cfg 286 1 :=
  Fast.Band.valid (r:=4) (k:=62) (s:=2) (by decide +kernel)
theorem rows287 : Fast.Chunk cfg 287 1 :=
  Fast.Band.valid (r:=4) (k:=64) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
