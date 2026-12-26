import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1245 : Fast.Chunk cfg 1245 1 :=
  Fast.Band.valid (r:=12) (k:=34) (s:=1) (by decide +kernel)
theorem rows1246 : Fast.Chunk cfg 1246 1 :=
  Fast.Band.valid (r:=12) (k:=35) (s:=1) (by decide +kernel)
theorem rows1247 : Fast.Chunk cfg 1247 1 :=
  Fast.Band.valid (r:=12) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
