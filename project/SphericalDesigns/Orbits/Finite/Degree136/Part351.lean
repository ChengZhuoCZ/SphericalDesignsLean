import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1053 : Fast.Chunk cfg 1053 1 :=
  Fast.Band.valid (r:=10) (k:=44) (s:=1) (by decide +kernel)
theorem rows1054 : Fast.Chunk cfg 1054 1 :=
  Fast.Band.valid (r:=10) (k:=45) (s:=1) (by decide +kernel)
theorem rows1055 : Fast.Chunk cfg 1055 1 :=
  Fast.Band.valid (r:=10) (k:=46) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
