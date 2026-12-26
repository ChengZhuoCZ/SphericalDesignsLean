import SphericalDesigns.Orbits.Finite.Degree074.Inputs

namespace SphericalDesigns.Orbits.Degree074
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows279 : Fast.Chunk cfg 279 7 :=
  Fast.Band.valid (r:=4) (k:=28) (s:=1) (by decide +kernel)
theorem rows286 : Fast.Chunk cfg 286 7 :=
  Fast.Band.valid (r:=4) (k:=35) (s:=1) (by decide +kernel)
theorem rows293 : Fast.Chunk cfg 293 1 :=
  Fast.Band.valid (r:=4) (k:=42) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree074
