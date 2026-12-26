import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows464 : Fast.Chunk cfg 464 2 :=
  Fast.Band.valid (r:=5) (k:=30) (s:=1) (by decide +kernel)
theorem rows466 : Fast.Chunk cfg 466 2 :=
  Fast.Band.valid (r:=5) (k:=32) (s:=1) (by decide +kernel)
theorem rows468 : Fast.Chunk cfg 468 2 :=
  Fast.Band.valid (r:=5) (k:=34) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102
