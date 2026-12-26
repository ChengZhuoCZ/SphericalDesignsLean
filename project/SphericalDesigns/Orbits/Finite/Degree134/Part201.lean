import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows603 : Fast.Chunk cfg 603 1 :=
  Fast.Band.valid (r:=5) (k:=9) (s:=1) (by decide +kernel)
theorem rows604 : Fast.Chunk cfg 604 1 :=
  Fast.Band.valid (r:=5) (k:=10) (s:=1) (by decide +kernel)
theorem rows605 : Fast.Chunk cfg 605 1 :=
  Fast.Band.valid (r:=5) (k:=11) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
