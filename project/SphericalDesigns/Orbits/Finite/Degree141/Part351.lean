import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1053 : Fast.Chunk cfg 1053 1 :=
  Fast.Band.valid (r:=20) (k:=28) (s:=2) (by decide +kernel)
theorem rows1054 : Fast.Chunk cfg 1054 1 :=
  Fast.Band.valid (r:=20) (k:=30) (s:=2) (by decide +kernel)
theorem rows1055 : Fast.Chunk cfg 1055 1 :=
  Fast.Band.valid (r:=20) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
