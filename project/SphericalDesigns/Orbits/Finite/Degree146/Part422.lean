import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1266 : Fast.Chunk cfg 1266 1 :=
  Fast.Band.valid (r:=12) (k:=31) (s:=1) (by decide +kernel)
theorem rows1267 : Fast.Chunk cfg 1267 1 :=
  Fast.Band.valid (r:=12) (k:=32) (s:=1) (by decide +kernel)
theorem rows1268 : Fast.Chunk cfg 1268 1 :=
  Fast.Band.valid (r:=12) (k:=33) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
