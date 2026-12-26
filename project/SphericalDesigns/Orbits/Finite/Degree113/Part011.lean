import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows98 : Fast.Chunk cfg 98 3 :=
  Fast.Band.valid (r:=1) (k:=84) (s:=2) (by decide +kernel)
theorem rows101 : Fast.Chunk cfg 101 3 :=
  Fast.Band.valid (r:=1) (k:=90) (s:=2) (by decide +kernel)
theorem rows104 : Fast.Chunk cfg 104 3 :=
  Fast.Band.valid (r:=1) (k:=96) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
