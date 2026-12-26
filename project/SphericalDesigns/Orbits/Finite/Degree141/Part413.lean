import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1239 : Fast.Chunk cfg 1239 1 :=
  Fast.Band.valid (r:=28) (k:=16) (s:=2) (by decide +kernel)
theorem rows1240 : Fast.Chunk cfg 1240 1 :=
  Fast.Band.valid (r:=28) (k:=18) (s:=2) (by decide +kernel)
theorem rows1241 : Fast.Chunk cfg 1241 1 :=
  Fast.Band.valid (r:=28) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
