import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows464 : Fast.Chunk cfg 464 2 :=
  Fast.Band.valid (r:=5) (k:=10) (s:=1) (by decide +kernel)
theorem rows466 : Fast.Chunk cfg 466 2 :=
  Fast.Band.valid (r:=5) (k:=12) (s:=1) (by decide +kernel)
theorem rows468 : Fast.Chunk cfg 468 2 :=
  Fast.Band.valid (r:=5) (k:=14) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110
