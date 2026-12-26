import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1353 : Fast.Chunk cfg 1353 1 :=
  Fast.Band.valid (r:=15) (k:=19) (s:=1) (by decide +kernel)
theorem rows1354 : Fast.Chunk cfg 1354 1 :=
  Fast.Band.valid (r:=15) (k:=20) (s:=1) (by decide +kernel)
theorem rows1355 : Fast.Chunk cfg 1355 1 :=
  Fast.Band.valid (r:=15) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
