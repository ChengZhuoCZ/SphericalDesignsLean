import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows143 : Fast.Chunk cfg 143 2 :=
  Fast.Band.valid (r:=2) (k:=8) (s:=2) (by decide +kernel)
theorem rows145 : Fast.Chunk cfg 145 2 :=
  Fast.Band.valid (r:=2) (k:=12) (s:=2) (by decide +kernel)
theorem rows147 : Fast.Chunk cfg 147 2 :=
  Fast.Band.valid (r:=2) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143
