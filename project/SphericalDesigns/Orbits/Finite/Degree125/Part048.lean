import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows286 : Fast.Chunk cfg 286 2 :=
  Fast.Band.valid (r:=5) (k:=4) (s:=2) (by decide +kernel)
theorem rows288 : Fast.Chunk cfg 288 2 :=
  Fast.Band.valid (r:=5) (k:=8) (s:=2) (by decide +kernel)
theorem rows290 : Fast.Chunk cfg 290 2 :=
  Fast.Band.valid (r:=5) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
