import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1053 : Fast.Chunk cfg 1053 1 :=
  Fast.Band.valid (r:=19) (k:=18) (s:=2) (by decide +kernel)
theorem rows1054 : Fast.Chunk cfg 1054 1 :=
  Fast.Band.valid (r:=19) (k:=20) (s:=2) (by decide +kernel)
theorem rows1055 : Fast.Chunk cfg 1055 1 :=
  Fast.Band.valid (r:=19) (k:=22) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
