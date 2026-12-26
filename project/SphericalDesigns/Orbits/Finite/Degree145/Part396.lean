import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1188 : Fast.Chunk cfg 1188 1 :=
  Fast.Band.valid (r:=23) (k:=32) (s:=2) (by decide +kernel)
theorem rows1189 : Fast.Chunk cfg 1189 1 :=
  Fast.Band.valid (r:=23) (k:=34) (s:=2) (by decide +kernel)
theorem rows1190 : Fast.Chunk cfg 1190 1 :=
  Fast.Band.valid (r:=23) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
