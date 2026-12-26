import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows275 : Fast.Chunk cfg 275 2 :=
  Fast.Band.valid (r:=2) (k:=74) (s:=1) (by decide +kernel)
theorem rows277 : Fast.Chunk cfg 277 2 :=
  Fast.Band.valid (r:=2) (k:=76) (s:=1) (by decide +kernel)
theorem rows279 : Fast.Chunk cfg 279 2 :=
  Fast.Band.valid (r:=2) (k:=78) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104
