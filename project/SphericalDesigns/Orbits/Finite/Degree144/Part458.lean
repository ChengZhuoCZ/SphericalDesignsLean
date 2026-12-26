import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1374 : Fast.Chunk cfg 1374 1 :=
  Fast.Band.valid (r:=16) (k:=15) (s:=1) (by decide +kernel)
theorem rows1375 : Fast.Chunk cfg 1375 1 :=
  Fast.Band.valid (r:=16) (k:=16) (s:=1) (by decide +kernel)
theorem rows1376 : Fast.Chunk cfg 1376 1 :=
  Fast.Band.valid (r:=17) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
