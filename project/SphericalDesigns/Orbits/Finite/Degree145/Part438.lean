import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1314 : Fast.Chunk cfg 1314 1 :=
  Fast.Band.valid (r:=29) (k:=20) (s:=2) (by decide +kernel)
theorem rows1315 : Fast.Chunk cfg 1315 1 :=
  Fast.Band.valid (r:=29) (k:=22) (s:=2) (by decide +kernel)
theorem rows1316 : Fast.Chunk cfg 1316 1 :=
  Fast.Band.valid (r:=29) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
