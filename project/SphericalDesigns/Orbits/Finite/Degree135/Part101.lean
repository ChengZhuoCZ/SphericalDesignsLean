import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows605 : Fast.Chunk cfg 605 2 :=
  Fast.Band.valid (r:=15) (k:=12) (s:=2) (by decide +kernel)
theorem rows607 : Fast.Chunk cfg 607 2 :=
  Fast.Band.valid (r:=16) (k:=0) (s:=2) (by decide +kernel)
theorem rows609 : Fast.Chunk cfg 609 2 :=
  Fast.Band.valid (r:=16) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
