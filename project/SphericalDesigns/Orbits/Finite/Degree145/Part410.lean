import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1230 : Fast.Chunk cfg 1230 1 :=
  Fast.Band.valid (r:=25) (k:=12) (s:=2) (by decide +kernel)
theorem rows1231 : Fast.Chunk cfg 1231 1 :=
  Fast.Band.valid (r:=25) (k:=14) (s:=2) (by decide +kernel)
theorem rows1232 : Fast.Chunk cfg 1232 1 :=
  Fast.Band.valid (r:=25) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
