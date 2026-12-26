import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows102 : Fast.Chunk cfg 102 2 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=1) (by decide +kernel)
theorem rows104 : Fast.Chunk cfg 104 2 :=
  Fast.Band.valid (r:=1) (k:=2) (s:=1) (by decide +kernel)
theorem rows106 : Fast.Chunk cfg 106 2 :=
  Fast.Band.valid (r:=1) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102
