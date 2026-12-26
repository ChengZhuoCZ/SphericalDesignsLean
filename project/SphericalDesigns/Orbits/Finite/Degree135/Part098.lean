import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows587 : Fast.Chunk cfg 587 2 :=
  Fast.Band.valid (r:=14) (k:=0) (s:=2) (by decide +kernel)
theorem rows589 : Fast.Chunk cfg 589 2 :=
  Fast.Band.valid (r:=14) (k:=4) (s:=2) (by decide +kernel)
theorem rows591 : Fast.Chunk cfg 591 2 :=
  Fast.Band.valid (r:=14) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
