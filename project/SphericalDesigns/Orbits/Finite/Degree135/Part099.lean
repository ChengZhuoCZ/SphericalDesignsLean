import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows593 : Fast.Chunk cfg 593 2 :=
  Fast.Band.valid (r:=14) (k:=12) (s:=2) (by decide +kernel)
theorem rows595 : Fast.Chunk cfg 595 2 :=
  Fast.Band.valid (r:=14) (k:=16) (s:=2) (by decide +kernel)
theorem rows597 : Fast.Chunk cfg 597 2 :=
  Fast.Band.valid (r:=14) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
