import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows192 : Fast.Chunk cfg 192 1 :=
  Fast.Band.valid (r:=1) (k:=52) (s:=1) (by decide +kernel)
theorem rows193 : Fast.Chunk cfg 193 1 :=
  Fast.Band.valid (r:=1) (k:=53) (s:=1) (by decide +kernel)
theorem rows194 : Fast.Chunk cfg 194 1 :=
  Fast.Band.valid (r:=1) (k:=54) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140
