import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows299 : Fast.Chunk cfg 299 2 :=
  Fast.Band.valid (r:=2) (k:=72) (s:=1) (by decide +kernel)
theorem rows301 : Fast.Chunk cfg 301 2 :=
  Fast.Band.valid (r:=2) (k:=74) (s:=1) (by decide +kernel)
theorem rows303 : Fast.Chunk cfg 303 2 :=
  Fast.Band.valid (r:=2) (k:=76) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
