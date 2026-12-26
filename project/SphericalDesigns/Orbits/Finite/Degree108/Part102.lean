import SphericalDesigns.Orbits.Finite.Degree108.Inputs

namespace SphericalDesigns.Orbits.Degree108
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows605 : Fast.Chunk cfg 605 2 :=
  Fast.Band.valid (r:=8) (k:=14) (s:=1) (by decide +kernel)
theorem rows607 : Fast.Chunk cfg 607 2 :=
  Fast.Band.valid (r:=8) (k:=16) (s:=1) (by decide +kernel)
theorem rows609 : Fast.Chunk cfg 609 2 :=
  Fast.Band.valid (r:=8) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree108
