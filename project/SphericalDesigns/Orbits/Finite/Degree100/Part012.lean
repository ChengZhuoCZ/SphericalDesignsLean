import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows106 : Fast.Chunk cfg 106 3 :=
  Fast.Band.valid (r:=1) (k:=6) (s:=1) (by decide +kernel)
theorem rows109 : Fast.Chunk cfg 109 3 :=
  Fast.Band.valid (r:=1) (k:=9) (s:=1) (by decide +kernel)
theorem rows112 : Fast.Chunk cfg 112 3 :=
  Fast.Band.valid (r:=1) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100
