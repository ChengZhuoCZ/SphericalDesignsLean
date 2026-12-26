import SphericalDesigns.Orbits.Finite.Degree108.Inputs

namespace SphericalDesigns.Orbits.Degree108
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows275 : Fast.Chunk cfg 275 2 :=
  Fast.Band.valid (r:=2) (k:=68) (s:=1) (by decide +kernel)
theorem rows277 : Fast.Chunk cfg 277 2 :=
  Fast.Band.valid (r:=2) (k:=70) (s:=1) (by decide +kernel)
theorem rows279 : Fast.Chunk cfg 279 2 :=
  Fast.Band.valid (r:=2) (k:=72) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree108
