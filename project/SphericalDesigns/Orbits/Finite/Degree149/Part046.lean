import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows275 : Fast.Chunk cfg 275 2 :=
  Fast.Band.valid (r:=4) (k:=12) (s:=2) (by decide +kernel)
theorem rows277 : Fast.Chunk cfg 277 2 :=
  Fast.Band.valid (r:=4) (k:=16) (s:=2) (by decide +kernel)
theorem rows279 : Fast.Chunk cfg 279 2 :=
  Fast.Band.valid (r:=4) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
