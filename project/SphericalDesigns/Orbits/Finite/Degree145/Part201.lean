import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows603 : Fast.Chunk cfg 603 1 :=
  Fast.Band.valid (r:=9) (k:=38) (s:=2) (by decide +kernel)
theorem rows604 : Fast.Chunk cfg 604 1 :=
  Fast.Band.valid (r:=9) (k:=40) (s:=2) (by decide +kernel)
theorem rows605 : Fast.Chunk cfg 605 1 :=
  Fast.Band.valid (r:=9) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
