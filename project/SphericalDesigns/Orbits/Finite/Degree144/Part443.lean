import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1329 : Fast.Chunk cfg 1329 1 :=
  Fast.Band.valid (r:=14) (k:=28) (s:=1) (by decide +kernel)
theorem rows1330 : Fast.Chunk cfg 1330 1 :=
  Fast.Band.valid (r:=14) (k:=29) (s:=1) (by decide +kernel)
theorem rows1331 : Fast.Chunk cfg 1331 1 :=
  Fast.Band.valid (r:=14) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
