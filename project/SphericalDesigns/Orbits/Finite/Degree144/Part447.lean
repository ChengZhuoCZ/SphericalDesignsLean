import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1341 : Fast.Chunk cfg 1341 1 :=
  Fast.Band.valid (r:=15) (k:=7) (s:=1) (by decide +kernel)
theorem rows1342 : Fast.Chunk cfg 1342 1 :=
  Fast.Band.valid (r:=15) (k:=8) (s:=1) (by decide +kernel)
theorem rows1343 : Fast.Chunk cfg 1343 1 :=
  Fast.Band.valid (r:=15) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
