import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows285 : Fast.Chunk cfg 285 1 :=
  Fast.Band.valid (r:=5) (k:=22) (s:=2) (by decide +kernel)
theorem rows286 : Fast.Chunk cfg 286 1 :=
  Fast.Band.valid (r:=5) (k:=24) (s:=2) (by decide +kernel)
theorem rows287 : Fast.Chunk cfg 287 1 :=
  Fast.Band.valid (r:=5) (k:=26) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
