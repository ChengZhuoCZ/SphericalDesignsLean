import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1065 : Fast.Chunk cfg 1065 1 :=
  Fast.Band.valid (r:=19) (k:=42) (s:=2) (by decide +kernel)
theorem rows1066 : Fast.Chunk cfg 1066 1 :=
  Fast.Band.valid (r:=19) (k:=44) (s:=2) (by decide +kernel)
theorem rows1067 : Fast.Chunk cfg 1067 1 :=
  Fast.Band.valid (r:=19) (k:=46) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
