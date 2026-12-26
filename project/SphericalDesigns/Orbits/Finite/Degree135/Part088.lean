import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows527 : Fast.Chunk cfg 527 2 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=2) (by decide +kernel)
theorem rows529 : Fast.Chunk cfg 529 2 :=
  Fast.Band.valid (r:=11) (k:=4) (s:=2) (by decide +kernel)
theorem rows531 : Fast.Chunk cfg 531 2 :=
  Fast.Band.valid (r:=11) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
