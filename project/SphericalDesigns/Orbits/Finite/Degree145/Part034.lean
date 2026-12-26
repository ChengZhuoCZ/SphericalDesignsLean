import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows102 : Fast.Chunk cfg 102 1 :=
  Fast.Band.valid (r:=1) (k:=60) (s:=2) (by decide +kernel)
theorem rows103 : Fast.Chunk cfg 103 1 :=
  Fast.Band.valid (r:=1) (k:=62) (s:=2) (by decide +kernel)
theorem rows104 : Fast.Chunk cfg 104 1 :=
  Fast.Band.valid (r:=1) (k:=64) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
