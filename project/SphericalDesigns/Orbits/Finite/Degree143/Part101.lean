import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows605 : Fast.Chunk cfg 605 2 :=
  Fast.Band.valid (r:=12) (k:=12) (s:=2) (by decide +kernel)
theorem rows607 : Fast.Chunk cfg 607 2 :=
  Fast.Band.valid (r:=12) (k:=16) (s:=2) (by decide +kernel)
theorem rows609 : Fast.Chunk cfg 609 2 :=
  Fast.Band.valid (r:=12) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143
