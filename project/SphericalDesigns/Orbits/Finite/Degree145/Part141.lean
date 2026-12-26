import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows423 : Fast.Chunk cfg 423 1 :=
  Fast.Band.valid (r:=6) (k:=32) (s:=2) (by decide +kernel)
theorem rows424 : Fast.Chunk cfg 424 1 :=
  Fast.Band.valid (r:=6) (k:=34) (s:=2) (by decide +kernel)
theorem rows425 : Fast.Chunk cfg 425 1 :=
  Fast.Band.valid (r:=6) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
