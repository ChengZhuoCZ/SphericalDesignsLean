import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1371 : Fast.Chunk cfg 1371 1 :=
  Fast.Band.valid (r:=16) (k:=12) (s:=1) (by decide +kernel)
theorem rows1372 : Fast.Chunk cfg 1372 1 :=
  Fast.Band.valid (r:=16) (k:=13) (s:=1) (by decide +kernel)
theorem rows1373 : Fast.Chunk cfg 1373 1 :=
  Fast.Band.valid (r:=16) (k:=14) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
