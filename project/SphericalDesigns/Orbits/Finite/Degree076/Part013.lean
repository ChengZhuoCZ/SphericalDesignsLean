import SphericalDesigns.Orbits.Finite.Degree076.Inputs

namespace SphericalDesigns.Orbits.Degree076
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows224 : Fast.Chunk cfg 224 6 :=
  Fast.Band.valid (r:=3) (k:=18) (s:=1) (by decide +kernel)
theorem rows230 : Fast.Chunk cfg 230 6 :=
  Fast.Band.valid (r:=3) (k:=24) (s:=1) (by decide +kernel)
theorem rows236 : Fast.Chunk cfg 236 6 :=
  Fast.Band.valid (r:=3) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree076
