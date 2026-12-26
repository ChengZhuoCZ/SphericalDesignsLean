import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows230 : Fast.Chunk cfg 230 3 :=
  Fast.Band.valid (r:=2) (k:=39) (s:=1) (by decide +kernel)
theorem rows233 : Fast.Chunk cfg 233 3 :=
  Fast.Band.valid (r:=2) (k:=42) (s:=1) (by decide +kernel)
theorem rows236 : Fast.Chunk cfg 236 3 :=
  Fast.Band.valid (r:=2) (k:=45) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100
