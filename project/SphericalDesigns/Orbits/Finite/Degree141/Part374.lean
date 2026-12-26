import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1122 : Fast.Chunk cfg 1122 1 :=
  Fast.Band.valid (r:=22) (k:=46) (s:=2) (by decide +kernel)
theorem rows1123 : Fast.Chunk cfg 1123 1 :=
  Fast.Band.valid (r:=22) (k:=48) (s:=2) (by decide +kernel)
theorem rows1124 : Fast.Chunk cfg 1124 1 :=
  Fast.Band.valid (r:=22) (k:=50) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
