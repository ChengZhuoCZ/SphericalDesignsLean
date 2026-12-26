import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows102 : Fast.Chunk cfg 102 1 :=
  Fast.Band.valid (r:=0) (k:=103) (s:=1) (by decide +kernel)
theorem rows103 : Fast.Chunk cfg 103 1 :=
  Fast.Band.valid (r:=0) (k:=104) (s:=1) (by decide +kernel)
theorem rows104 : Fast.Chunk cfg 104 1 :=
  Fast.Band.valid (r:=0) (k:=105) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
