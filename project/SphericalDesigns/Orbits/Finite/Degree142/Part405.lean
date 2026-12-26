import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1215 : Fast.Chunk cfg 1215 1 :=
  Fast.Band.valid (r:=12) (k:=28) (s:=1) (by decide +kernel)
theorem rows1216 : Fast.Chunk cfg 1216 1 :=
  Fast.Band.valid (r:=12) (k:=29) (s:=1) (by decide +kernel)
theorem rows1217 : Fast.Chunk cfg 1217 1 :=
  Fast.Band.valid (r:=12) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
