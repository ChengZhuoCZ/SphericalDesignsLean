import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1092 : Fast.Chunk cfg 1092 1 :=
  Fast.Band.valid (r:=21) (k:=44) (s:=2) (by decide +kernel)
theorem rows1093 : Fast.Chunk cfg 1093 1 :=
  Fast.Band.valid (r:=21) (k:=46) (s:=2) (by decide +kernel)
theorem rows1094 : Fast.Chunk cfg 1094 1 :=
  Fast.Band.valid (r:=21) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
