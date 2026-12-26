import SphericalDesigns.Orbits.Finite.Degree103.Inputs

namespace SphericalDesigns.Orbits.Degree103
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows256 : Fast.Chunk cfg 256 5 :=
  Fast.Band.valid (r:=6) (k:=10) (s:=2) (by decide +kernel)
theorem rows261 : Fast.Chunk cfg 261 5 :=
  Fast.Band.valid (r:=6) (k:=20) (s:=2) (by decide +kernel)
theorem rows266 : Fast.Chunk cfg 266 5 :=
  Fast.Band.valid (r:=6) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree103
