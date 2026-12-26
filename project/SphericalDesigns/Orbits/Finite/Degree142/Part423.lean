import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1269 : Fast.Chunk cfg 1269 1 :=
  Fast.Band.valid (r:=13) (k:=35) (s:=1) (by decide +kernel)
theorem rows1270 : Fast.Chunk cfg 1270 1 :=
  Fast.Band.valid (r:=13) (k:=36) (s:=1) (by decide +kernel)
theorem rows1271 : Fast.Chunk cfg 1271 1 :=
  Fast.Band.valid (r:=13) (k:=37) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
