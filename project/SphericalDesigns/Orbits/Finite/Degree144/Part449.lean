import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1347 : Fast.Chunk cfg 1347 1 :=
  Fast.Band.valid (r:=15) (k:=13) (s:=1) (by decide +kernel)
theorem rows1348 : Fast.Chunk cfg 1348 1 :=
  Fast.Band.valid (r:=15) (k:=14) (s:=1) (by decide +kernel)
theorem rows1349 : Fast.Chunk cfg 1349 1 :=
  Fast.Band.valid (r:=15) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
