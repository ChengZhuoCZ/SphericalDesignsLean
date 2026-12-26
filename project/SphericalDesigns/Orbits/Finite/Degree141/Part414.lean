import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1242 : Fast.Chunk cfg 1242 1 :=
  Fast.Band.valid (r:=28) (k:=22) (s:=2) (by decide +kernel)
theorem rows1243 : Fast.Chunk cfg 1243 1 :=
  Fast.Band.valid (r:=28) (k:=24) (s:=2) (by decide +kernel)
theorem rows1244 : Fast.Chunk cfg 1244 1 :=
  Fast.Band.valid (r:=28) (k:=26) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
