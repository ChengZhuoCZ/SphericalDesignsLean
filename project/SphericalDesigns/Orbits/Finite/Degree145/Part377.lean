import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1131 : Fast.Chunk cfg 1131 1 :=
  Fast.Band.valid (r:=21) (k:=38) (s:=2) (by decide +kernel)
theorem rows1132 : Fast.Chunk cfg 1132 1 :=
  Fast.Band.valid (r:=21) (k:=40) (s:=2) (by decide +kernel)
theorem rows1133 : Fast.Chunk cfg 1133 1 :=
  Fast.Band.valid (r:=21) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
