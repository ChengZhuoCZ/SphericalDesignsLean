import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1053 : Fast.Chunk cfg 1053 1 :=
  Fast.Band.valid (r:=14) (k:=4) (s:=1) (by decide +kernel)
theorem rows1054 : Fast.Chunk cfg 1054 1 :=
  Fast.Band.valid (r:=14) (k:=5) (s:=1) (by decide +kernel)
theorem rows1055 : Fast.Chunk cfg 1055 1 :=
  Fast.Band.valid (r:=14) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
