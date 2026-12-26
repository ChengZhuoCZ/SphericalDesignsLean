import SphericalDesigns.Orbits.Finite.Degree073.Inputs

namespace SphericalDesigns.Orbits.Degree073
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows286 : Fast.Chunk cfg 286 7 :=
  Fast.Band.valid (r:=10) (k:=14) (s:=2) (by decide +kernel)
theorem rows293 : Fast.Chunk cfg 293 3 :=
  Fast.Band.valid (r:=10) (k:=28) (s:=2) (by decide +kernel)
theorem rows296 : Fast.Chunk cfg 296 7 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree073
