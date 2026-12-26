import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1296 : Fast.Chunk cfg 1296 1 :=
  Fast.Band.valid (r:=13) (k:=36) (s:=1) (by decide +kernel)
theorem rows1297 : Fast.Chunk cfg 1297 1 :=
  Fast.Band.valid (r:=13) (k:=37) (s:=1) (by decide +kernel)
theorem rows1298 : Fast.Chunk cfg 1298 1 :=
  Fast.Band.valid (r:=13) (k:=38) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
