import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1215 : Fast.Chunk cfg 1215 1 :=
  Fast.Band.valid (r:=24) (k:=32) (s:=2) (by decide +kernel)
theorem rows1216 : Fast.Chunk cfg 1216 1 :=
  Fast.Band.valid (r:=24) (k:=34) (s:=2) (by decide +kernel)
theorem rows1217 : Fast.Chunk cfg 1217 1 :=
  Fast.Band.valid (r:=24) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
