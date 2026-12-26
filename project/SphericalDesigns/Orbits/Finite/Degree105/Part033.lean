import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows196 : Fast.Chunk cfg 196 2 :=
  Fast.Band.valid (r:=3) (k:=88) (s:=2) (by decide +kernel)
theorem rows198 : Fast.Chunk cfg 198 1 :=
  Fast.Band.valid (r:=3) (k:=92) (s:=2) (by decide +kernel)
theorem rows199 : Fast.Chunk cfg 199 2 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
