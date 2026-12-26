import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows546 : Fast.Chunk cfg 546 1 :=
  Fast.Band.valid (r:=11) (k:=16) (s:=2) (by decide +kernel)
theorem rows547 : Fast.Chunk cfg 547 1 :=
  Fast.Band.valid (r:=11) (k:=18) (s:=2) (by decide +kernel)
theorem rows548 : Fast.Chunk cfg 548 1 :=
  Fast.Band.valid (r:=11) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
