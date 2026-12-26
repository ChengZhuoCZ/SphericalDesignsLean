import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1224 : Fast.Chunk cfg 1224 1 :=
  Fast.Band.valid (r:=27) (k:=20) (s:=2) (by decide +kernel)
theorem rows1225 : Fast.Chunk cfg 1225 1 :=
  Fast.Band.valid (r:=27) (k:=22) (s:=2) (by decide +kernel)
theorem rows1226 : Fast.Chunk cfg 1226 1 :=
  Fast.Band.valid (r:=27) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
