import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1161 : Fast.Chunk cfg 1161 1 :=
  Fast.Band.valid (r:=22) (k:=36) (s:=2) (by decide +kernel)
theorem rows1162 : Fast.Chunk cfg 1162 1 :=
  Fast.Band.valid (r:=22) (k:=38) (s:=2) (by decide +kernel)
theorem rows1163 : Fast.Chunk cfg 1163 1 :=
  Fast.Band.valid (r:=22) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
