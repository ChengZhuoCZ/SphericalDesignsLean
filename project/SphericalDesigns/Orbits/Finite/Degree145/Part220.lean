import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows660 : Fast.Chunk cfg 660 1 :=
  Fast.Band.valid (r:=10) (k:=42) (s:=2) (by decide +kernel)
theorem rows661 : Fast.Chunk cfg 661 1 :=
  Fast.Band.valid (r:=10) (k:=44) (s:=2) (by decide +kernel)
theorem rows662 : Fast.Chunk cfg 662 1 :=
  Fast.Band.valid (r:=10) (k:=46) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
