import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows188 : Fast.Chunk cfg 188 3 :=
  Fast.Band.valid (r:=3) (k:=54) (s:=2) (by decide +kernel)
theorem rows191 : Fast.Chunk cfg 191 3 :=
  Fast.Band.valid (r:=3) (k:=60) (s:=2) (by decide +kernel)
theorem rows194 : Fast.Chunk cfg 194 3 :=
  Fast.Band.valid (r:=3) (k:=66) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
