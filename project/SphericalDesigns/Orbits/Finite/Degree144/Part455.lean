import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1365 : Fast.Chunk cfg 1365 1 :=
  Fast.Band.valid (r:=16) (k:=6) (s:=1) (by decide +kernel)
theorem rows1366 : Fast.Chunk cfg 1366 1 :=
  Fast.Band.valid (r:=16) (k:=7) (s:=1) (by decide +kernel)
theorem rows1367 : Fast.Chunk cfg 1367 1 :=
  Fast.Band.valid (r:=16) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
