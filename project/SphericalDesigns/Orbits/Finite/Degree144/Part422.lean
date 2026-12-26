import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1266 : Fast.Chunk cfg 1266 1 :=
  Fast.Band.valid (r:=13) (k:=6) (s:=1) (by decide +kernel)
theorem rows1267 : Fast.Chunk cfg 1267 1 :=
  Fast.Band.valid (r:=13) (k:=7) (s:=1) (by decide +kernel)
theorem rows1268 : Fast.Chunk cfg 1268 1 :=
  Fast.Band.valid (r:=13) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
