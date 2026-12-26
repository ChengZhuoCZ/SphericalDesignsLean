import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows546 : Fast.Chunk cfg 546 1 :=
  Fast.Band.valid (r:=8) (k:=38) (s:=2) (by decide +kernel)
theorem rows547 : Fast.Chunk cfg 547 1 :=
  Fast.Band.valid (r:=8) (k:=40) (s:=2) (by decide +kernel)
theorem rows548 : Fast.Chunk cfg 548 1 :=
  Fast.Band.valid (r:=8) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
