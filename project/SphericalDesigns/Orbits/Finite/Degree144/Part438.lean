import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1314 : Fast.Chunk cfg 1314 1 :=
  Fast.Band.valid (r:=14) (k:=13) (s:=1) (by decide +kernel)
theorem rows1315 : Fast.Chunk cfg 1315 1 :=
  Fast.Band.valid (r:=14) (k:=14) (s:=1) (by decide +kernel)
theorem rows1316 : Fast.Chunk cfg 1316 1 :=
  Fast.Band.valid (r:=14) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
