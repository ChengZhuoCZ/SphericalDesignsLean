import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows546 : Fast.Chunk cfg 546 1 :=
  Fast.Band.valid (r:=5) (k:=12) (s:=1) (by decide +kernel)
theorem rows547 : Fast.Chunk cfg 547 1 :=
  Fast.Band.valid (r:=5) (k:=13) (s:=1) (by decide +kernel)
theorem rows548 : Fast.Chunk cfg 548 1 :=
  Fast.Band.valid (r:=5) (k:=14) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
