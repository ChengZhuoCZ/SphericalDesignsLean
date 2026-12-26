import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1281 : Fast.Chunk cfg 1281 1 :=
  Fast.Band.valid (r:=12) (k:=46) (s:=1) (by decide +kernel)
theorem rows1282 : Fast.Chunk cfg 1282 1 :=
  Fast.Band.valid (r:=12) (k:=47) (s:=1) (by decide +kernel)
theorem rows1283 : Fast.Chunk cfg 1283 1 :=
  Fast.Band.valid (r:=12) (k:=48) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
