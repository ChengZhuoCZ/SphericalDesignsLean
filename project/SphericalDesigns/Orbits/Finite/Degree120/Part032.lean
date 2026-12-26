import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows192 : Fast.Chunk cfg 192 2 :=
  Fast.Band.valid (r:=1) (k:=72) (s:=1) (by decide +kernel)
theorem rows194 : Fast.Chunk cfg 194 2 :=
  Fast.Band.valid (r:=1) (k:=74) (s:=1) (by decide +kernel)
theorem rows196 : Fast.Chunk cfg 196 2 :=
  Fast.Band.valid (r:=1) (k:=76) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
