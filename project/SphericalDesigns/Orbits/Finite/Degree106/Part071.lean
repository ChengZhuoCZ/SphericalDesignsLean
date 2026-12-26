import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows423 : Fast.Chunk cfg 423 2 :=
  Fast.Band.valid (r:=4) (k:=44) (s:=1) (by decide +kernel)
theorem rows425 : Fast.Chunk cfg 425 2 :=
  Fast.Band.valid (r:=4) (k:=46) (s:=1) (by decide +kernel)
theorem rows427 : Fast.Chunk cfg 427 2 :=
  Fast.Band.valid (r:=4) (k:=48) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
