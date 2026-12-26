import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1134 : Fast.Chunk cfg 1134 1 :=
  Fast.Band.valid (r:=21) (k:=44) (s:=2) (by decide +kernel)
theorem rows1135 : Fast.Chunk cfg 1135 1 :=
  Fast.Band.valid (r:=21) (k:=46) (s:=2) (by decide +kernel)
theorem rows1136 : Fast.Chunk cfg 1136 1 :=
  Fast.Band.valid (r:=21) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
