import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1164 : Fast.Chunk cfg 1164 1 :=
  Fast.Band.valid (r:=22) (k:=42) (s:=2) (by decide +kernel)
theorem rows1165 : Fast.Chunk cfg 1165 1 :=
  Fast.Band.valid (r:=22) (k:=44) (s:=2) (by decide +kernel)
theorem rows1166 : Fast.Chunk cfg 1166 1 :=
  Fast.Band.valid (r:=22) (k:=46) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
