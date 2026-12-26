import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows219 : Fast.Chunk cfg 219 2 :=
  Fast.Band.valid (r:=4) (k:=40) (s:=2) (by decide +kernel)
theorem rows221 : Fast.Chunk cfg 221 2 :=
  Fast.Band.valid (r:=4) (k:=44) (s:=2) (by decide +kernel)
theorem rows223 : Fast.Chunk cfg 223 2 :=
  Fast.Band.valid (r:=4) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
