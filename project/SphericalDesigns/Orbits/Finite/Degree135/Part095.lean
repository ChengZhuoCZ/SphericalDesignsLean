import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows569 : Fast.Chunk cfg 569 2 :=
  Fast.Band.valid (r:=12) (k:=36) (s:=2) (by decide +kernel)
theorem rows571 : Fast.Chunk cfg 571 2 :=
  Fast.Band.valid (r:=13) (k:=0) (s:=2) (by decide +kernel)
theorem rows573 : Fast.Chunk cfg 573 2 :=
  Fast.Band.valid (r:=13) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
