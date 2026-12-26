import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1314 : Fast.Chunk cfg 1314 1 :=
  Fast.Band.valid (r:=13) (k:=28) (s:=1) (by decide +kernel)
theorem rows1315 : Fast.Chunk cfg 1315 1 :=
  Fast.Band.valid (r:=13) (k:=29) (s:=1) (by decide +kernel)
theorem rows1316 : Fast.Chunk cfg 1316 1 :=
  Fast.Band.valid (r:=13) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
