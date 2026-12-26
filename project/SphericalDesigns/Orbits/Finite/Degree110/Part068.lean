import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows405 : Fast.Chunk cfg 405 2 :=
  Fast.Band.valid (r:=4) (k:=22) (s:=1) (by decide +kernel)
theorem rows407 : Fast.Chunk cfg 407 2 :=
  Fast.Band.valid (r:=4) (k:=24) (s:=1) (by decide +kernel)
theorem rows409 : Fast.Chunk cfg 409 2 :=
  Fast.Band.valid (r:=4) (k:=26) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110
