import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows131 : Fast.Chunk cfg 131 2 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=2) (by decide +kernel)
theorem rows133 : Fast.Chunk cfg 133 2 :=
  Fast.Band.valid (r:=2) (k:=4) (s:=2) (by decide +kernel)
theorem rows135 : Fast.Chunk cfg 135 2 :=
  Fast.Band.valid (r:=2) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
