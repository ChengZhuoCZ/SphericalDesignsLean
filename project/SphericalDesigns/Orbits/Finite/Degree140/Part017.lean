import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows51 : Fast.Chunk cfg 51 1 :=
  Fast.Band.valid (r:=0) (k:=52) (s:=1) (by decide +kernel)
theorem rows52 : Fast.Chunk cfg 52 1 :=
  Fast.Band.valid (r:=0) (k:=53) (s:=1) (by decide +kernel)
theorem rows53 : Fast.Chunk cfg 53 1 :=
  Fast.Band.valid (r:=0) (k:=54) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140
