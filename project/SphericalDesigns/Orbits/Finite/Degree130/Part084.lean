import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows252 : Fast.Chunk cfg 252 1 :=
  Fast.Band.valid (r:=2) (k:=1) (s:=1) (by decide +kernel)
theorem rows253 : Fast.Chunk cfg 253 1 :=
  Fast.Band.valid (r:=2) (k:=2) (s:=1) (by decide +kernel)
theorem rows254 : Fast.Chunk cfg 254 1 :=
  Fast.Band.valid (r:=2) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
