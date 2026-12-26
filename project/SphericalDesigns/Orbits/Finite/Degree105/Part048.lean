import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows284 : Fast.Chunk cfg 284 2 :=
  Fast.Band.valid (r:=5) (k:=80) (s:=2) (by decide +kernel)
theorem rows286 : Fast.Chunk cfg 286 1 :=
  Fast.Band.valid (r:=5) (k:=84) (s:=2) (by decide +kernel)
theorem rows287 : Fast.Chunk cfg 287 2 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
