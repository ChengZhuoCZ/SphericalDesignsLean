import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1044 : Fast.Chunk cfg 1044 1 :=
  Fast.Band.valid (r:=19) (k:=0) (s:=2) (by decide +kernel)
theorem rows1045 : Fast.Chunk cfg 1045 1 :=
  Fast.Band.valid (r:=19) (k:=2) (s:=2) (by decide +kernel)
theorem rows1046 : Fast.Chunk cfg 1046 1 :=
  Fast.Band.valid (r:=19) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
