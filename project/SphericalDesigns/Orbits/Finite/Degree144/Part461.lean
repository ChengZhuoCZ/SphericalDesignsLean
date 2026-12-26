import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1383 : Fast.Chunk cfg 1383 1 :=
  Fast.Band.valid (r:=17) (k:=7) (s:=1) (by decide +kernel)
theorem rows1384 : Fast.Chunk cfg 1384 1 :=
  Fast.Band.valid (r:=17) (k:=8) (s:=1) (by decide +kernel)
theorem rows1385 : Fast.Chunk cfg 1385 1 :=
  Fast.Band.valid (r:=18) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
