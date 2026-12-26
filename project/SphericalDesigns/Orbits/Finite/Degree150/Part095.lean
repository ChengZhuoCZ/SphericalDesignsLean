import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows285 : Fast.Chunk cfg 285 1 :=
  Fast.Band.valid (r:=1) (k:=135) (s:=1) (by decide +kernel)
theorem rows286 : Fast.Chunk cfg 286 1 :=
  Fast.Band.valid (r:=1) (k:=136) (s:=1) (by decide +kernel)
theorem rows287 : Fast.Chunk cfg 287 1 :=
  Fast.Band.valid (r:=1) (k:=137) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
