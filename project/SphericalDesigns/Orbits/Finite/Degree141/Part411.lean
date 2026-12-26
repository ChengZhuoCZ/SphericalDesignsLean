import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1233 : Fast.Chunk cfg 1233 1 :=
  Fast.Band.valid (r:=28) (k:=4) (s:=2) (by decide +kernel)
theorem rows1234 : Fast.Chunk cfg 1234 1 :=
  Fast.Band.valid (r:=28) (k:=6) (s:=2) (by decide +kernel)
theorem rows1235 : Fast.Chunk cfg 1235 1 :=
  Fast.Band.valid (r:=28) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
