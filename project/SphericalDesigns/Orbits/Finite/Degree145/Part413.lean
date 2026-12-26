import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1239 : Fast.Chunk cfg 1239 1 :=
  Fast.Band.valid (r:=25) (k:=30) (s:=2) (by decide +kernel)
theorem rows1240 : Fast.Chunk cfg 1240 1 :=
  Fast.Band.valid (r:=25) (k:=32) (s:=2) (by decide +kernel)
theorem rows1241 : Fast.Chunk cfg 1241 1 :=
  Fast.Band.valid (r:=25) (k:=34) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
