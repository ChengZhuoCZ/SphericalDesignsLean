import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1308 : Fast.Chunk cfg 1308 1 :=
  Fast.Band.valid (r:=14) (k:=7) (s:=1) (by decide +kernel)
theorem rows1309 : Fast.Chunk cfg 1309 1 :=
  Fast.Band.valid (r:=14) (k:=8) (s:=1) (by decide +kernel)
theorem rows1310 : Fast.Chunk cfg 1310 1 :=
  Fast.Band.valid (r:=14) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
