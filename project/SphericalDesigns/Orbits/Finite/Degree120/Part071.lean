import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows423 : Fast.Chunk cfg 423 2 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=1) (by decide +kernel)
theorem rows425 : Fast.Chunk cfg 425 2 :=
  Fast.Band.valid (r:=4) (k:=2) (s:=1) (by decide +kernel)
theorem rows427 : Fast.Chunk cfg 427 2 :=
  Fast.Band.valid (r:=4) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
