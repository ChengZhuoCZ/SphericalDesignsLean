import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1224 : Fast.Chunk cfg 1224 1 :=
  Fast.Band.valid (r:=11) (k:=48) (s:=1) (by decide +kernel)
theorem rows1225 : Fast.Chunk cfg 1225 1 :=
  Fast.Band.valid (r:=11) (k:=49) (s:=1) (by decide +kernel)
theorem rows1226 : Fast.Chunk cfg 1226 1 :=
  Fast.Band.valid (r:=11) (k:=50) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
