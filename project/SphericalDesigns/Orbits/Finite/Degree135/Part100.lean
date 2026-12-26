import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows599 : Fast.Chunk cfg 599 2 :=
  Fast.Band.valid (r:=15) (k:=0) (s:=2) (by decide +kernel)
theorem rows601 : Fast.Chunk cfg 601 2 :=
  Fast.Band.valid (r:=15) (k:=4) (s:=2) (by decide +kernel)
theorem rows603 : Fast.Chunk cfg 603 2 :=
  Fast.Band.valid (r:=15) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
