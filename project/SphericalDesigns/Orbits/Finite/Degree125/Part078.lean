import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows464 : Fast.Chunk cfg 464 2 :=
  Fast.Band.valid (r:=9) (k:=12) (s:=2) (by decide +kernel)
theorem rows466 : Fast.Chunk cfg 466 2 :=
  Fast.Band.valid (r:=9) (k:=16) (s:=2) (by decide +kernel)
theorem rows468 : Fast.Chunk cfg 468 2 :=
  Fast.Band.valid (r:=9) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
