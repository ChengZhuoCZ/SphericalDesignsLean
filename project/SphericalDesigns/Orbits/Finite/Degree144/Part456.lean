import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1368 : Fast.Chunk cfg 1368 1 :=
  Fast.Band.valid (r:=16) (k:=9) (s:=1) (by decide +kernel)
theorem rows1369 : Fast.Chunk cfg 1369 1 :=
  Fast.Band.valid (r:=16) (k:=10) (s:=1) (by decide +kernel)
theorem rows1370 : Fast.Chunk cfg 1370 1 :=
  Fast.Band.valid (r:=16) (k:=11) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
