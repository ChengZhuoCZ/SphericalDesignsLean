import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1302 : Fast.Chunk cfg 1302 1 :=
  Fast.Band.valid (r:=14) (k:=1) (s:=1) (by decide +kernel)
theorem rows1303 : Fast.Chunk cfg 1303 1 :=
  Fast.Band.valid (r:=14) (k:=2) (s:=1) (by decide +kernel)
theorem rows1304 : Fast.Chunk cfg 1304 1 :=
  Fast.Band.valid (r:=14) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
