import SphericalDesigns.Orbits.Finite.Degree081.Inputs

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows75 : Fast.Chunk cfg 75 4 :=
  Fast.Band.valid (r:=1) (k:=70) (s:=2) (by decide +kernel)
theorem rows79 : Fast.Chunk cfg 79 5 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=2) (by decide +kernel)
theorem rows84 : Fast.Chunk cfg 84 5 :=
  Fast.Band.valid (r:=2) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree081
