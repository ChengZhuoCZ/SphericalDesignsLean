import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1269 : Fast.Chunk cfg 1269 1 :=
  Fast.Band.valid (r:=27) (k:=2) (s:=2) (by decide +kernel)
theorem rows1270 : Fast.Chunk cfg 1270 1 :=
  Fast.Band.valid (r:=27) (k:=4) (s:=2) (by decide +kernel)
theorem rows1271 : Fast.Chunk cfg 1271 1 :=
  Fast.Band.valid (r:=27) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
