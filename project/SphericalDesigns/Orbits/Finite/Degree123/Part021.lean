import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows185 : Fast.Chunk cfg 185 3 :=
  Fast.Band.valid (r:=3) (k:=24) (s:=2) (by decide +kernel)
theorem rows188 : Fast.Chunk cfg 188 3 :=
  Fast.Band.valid (r:=3) (k:=30) (s:=2) (by decide +kernel)
theorem rows191 : Fast.Chunk cfg 191 3 :=
  Fast.Band.valid (r:=3) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
