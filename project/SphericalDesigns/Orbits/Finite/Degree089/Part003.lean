import SphericalDesigns.Orbits.Finite.Degree089.Inputs

namespace SphericalDesigns.Orbits.Degree089
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows84 : Fast.Chunk cfg 84 10 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=2) (by decide +kernel)
theorem rows94 : Fast.Chunk cfg 94 10 :=
  Fast.Band.valid (r:=2) (k:=20) (s:=2) (by decide +kernel)
theorem rows104 : Fast.Chunk cfg 104 10 :=
  Fast.Band.valid (r:=2) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree089
