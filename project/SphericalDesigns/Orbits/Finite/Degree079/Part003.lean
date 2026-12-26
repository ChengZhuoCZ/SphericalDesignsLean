import SphericalDesigns.Orbits.Finite.Degree079.Inputs

namespace SphericalDesigns.Orbits.Degree079
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows104 : Fast.Chunk cfg 104 14 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=2) (by decide +kernel)
theorem rows118 : Fast.Chunk cfg 118 11 :=
  Fast.Band.valid (r:=3) (k:=28) (s:=2) (by decide +kernel)
theorem rows129 : Fast.Chunk cfg 129 14 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree079
