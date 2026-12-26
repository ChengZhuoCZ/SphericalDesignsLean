import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1242 : Fast.Chunk cfg 1242 1 :=
  Fast.Band.valid (r:=25) (k:=36) (s:=2) (by decide +kernel)
theorem rows1243 : Fast.Chunk cfg 1243 1 :=
  Fast.Band.valid (r:=25) (k:=38) (s:=2) (by decide +kernel)
theorem rows1244 : Fast.Chunk cfg 1244 1 :=
  Fast.Band.valid (r:=25) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
