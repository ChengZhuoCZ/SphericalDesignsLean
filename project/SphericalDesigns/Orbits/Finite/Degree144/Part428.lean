import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1284 : Fast.Chunk cfg 1284 1 :=
  Fast.Band.valid (r:=13) (k:=24) (s:=1) (by decide +kernel)
theorem rows1285 : Fast.Chunk cfg 1285 1 :=
  Fast.Band.valid (r:=13) (k:=25) (s:=1) (by decide +kernel)
theorem rows1286 : Fast.Chunk cfg 1286 1 :=
  Fast.Band.valid (r:=13) (k:=26) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
