import SphericalDesigns.Orbits.Finite.Degree103.Inputs

namespace SphericalDesigns.Orbits.Degree103
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows188 : Fast.Chunk cfg 188 5 :=
  Fast.Band.valid (r:=4) (k:=10) (s:=2) (by decide +kernel)
theorem rows193 : Fast.Chunk cfg 193 5 :=
  Fast.Band.valid (r:=4) (k:=20) (s:=2) (by decide +kernel)
theorem rows198 : Fast.Chunk cfg 198 5 :=
  Fast.Band.valid (r:=4) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree103
