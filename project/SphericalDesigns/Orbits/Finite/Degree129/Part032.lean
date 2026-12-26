import SphericalDesigns.Orbits.Finite.Degree129.Inputs

namespace SphericalDesigns.Orbits.Degree129
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows283 : Fast.Chunk cfg 283 3 :=
  Fast.Band.valid (r:=5) (k:=18) (s:=2) (by decide +kernel)
theorem rows286 : Fast.Chunk cfg 286 3 :=
  Fast.Band.valid (r:=5) (k:=24) (s:=2) (by decide +kernel)
theorem rows289 : Fast.Chunk cfg 289 3 :=
  Fast.Band.valid (r:=5) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree129
