import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1215 : Fast.Chunk cfg 1215 1 :=
  Fast.Band.valid (r:=11) (k:=39) (s:=1) (by decide +kernel)
theorem rows1216 : Fast.Chunk cfg 1216 1 :=
  Fast.Band.valid (r:=11) (k:=40) (s:=1) (by decide +kernel)
theorem rows1217 : Fast.Chunk cfg 1217 1 :=
  Fast.Band.valid (r:=11) (k:=41) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
