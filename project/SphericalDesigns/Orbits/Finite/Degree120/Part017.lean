import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows102 : Fast.Chunk cfg 102 2 :=
  Fast.Band.valid (r:=0) (k:=103) (s:=1) (by decide +kernel)
theorem rows104 : Fast.Chunk cfg 104 2 :=
  Fast.Band.valid (r:=0) (k:=105) (s:=1) (by decide +kernel)
theorem rows106 : Fast.Chunk cfg 106 2 :=
  Fast.Band.valid (r:=0) (k:=107) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
