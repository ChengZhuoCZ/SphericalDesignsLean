import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1338 : Fast.Chunk cfg 1338 1 :=
  Fast.Band.valid (r:=15) (k:=4) (s:=1) (by decide +kernel)
theorem rows1339 : Fast.Chunk cfg 1339 1 :=
  Fast.Band.valid (r:=15) (k:=5) (s:=1) (by decide +kernel)
theorem rows1340 : Fast.Chunk cfg 1340 1 :=
  Fast.Band.valid (r:=15) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
