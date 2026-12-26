import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1380 : Fast.Chunk cfg 1380 1 :=
  Fast.Band.valid (r:=17) (k:=4) (s:=1) (by decide +kernel)
theorem rows1381 : Fast.Chunk cfg 1381 1 :=
  Fast.Band.valid (r:=17) (k:=5) (s:=1) (by decide +kernel)
theorem rows1382 : Fast.Chunk cfg 1382 1 :=
  Fast.Band.valid (r:=17) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
