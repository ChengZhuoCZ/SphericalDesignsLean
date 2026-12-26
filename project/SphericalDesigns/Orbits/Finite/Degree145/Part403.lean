import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1209 : Fast.Chunk cfg 1209 1 :=
  Fast.Band.valid (r:=24) (k:=20) (s:=2) (by decide +kernel)
theorem rows1210 : Fast.Chunk cfg 1210 1 :=
  Fast.Band.valid (r:=24) (k:=22) (s:=2) (by decide +kernel)
theorem rows1211 : Fast.Chunk cfg 1211 1 :=
  Fast.Band.valid (r:=24) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
