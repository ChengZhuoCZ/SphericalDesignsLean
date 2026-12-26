import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1230 : Fast.Chunk cfg 1230 1 :=
  Fast.Band.valid (r:=15) (k:=16) (s:=1) (by decide +kernel)
theorem rows1231 : Fast.Chunk cfg 1231 1 :=
  Fast.Band.valid (r:=16) (k:=0) (s:=1) (by decide +kernel)
theorem rows1232 : Fast.Chunk cfg 1232 1 :=
  Fast.Band.valid (r:=16) (k:=1) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
