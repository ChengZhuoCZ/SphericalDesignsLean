import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1317 : Fast.Chunk cfg 1317 1 :=
  Fast.Band.valid (r:=14) (k:=16) (s:=1) (by decide +kernel)
theorem rows1318 : Fast.Chunk cfg 1318 1 :=
  Fast.Band.valid (r:=14) (k:=17) (s:=1) (by decide +kernel)
theorem rows1319 : Fast.Chunk cfg 1319 1 :=
  Fast.Band.valid (r:=14) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
