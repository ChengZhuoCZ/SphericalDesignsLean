import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1287 : Fast.Chunk cfg 1287 1 :=
  Fast.Band.valid (r:=13) (k:=1) (s:=1) (by decide +kernel)
theorem rows1288 : Fast.Chunk cfg 1288 1 :=
  Fast.Band.valid (r:=13) (k:=2) (s:=1) (by decide +kernel)
theorem rows1289 : Fast.Chunk cfg 1289 1 :=
  Fast.Band.valid (r:=13) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
