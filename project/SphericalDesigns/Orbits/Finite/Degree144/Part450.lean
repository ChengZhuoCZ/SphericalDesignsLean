import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1350 : Fast.Chunk cfg 1350 1 :=
  Fast.Band.valid (r:=15) (k:=16) (s:=1) (by decide +kernel)
theorem rows1351 : Fast.Chunk cfg 1351 1 :=
  Fast.Band.valid (r:=15) (k:=17) (s:=1) (by decide +kernel)
theorem rows1352 : Fast.Chunk cfg 1352 1 :=
  Fast.Band.valid (r:=15) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
