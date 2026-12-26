import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1344 : Fast.Chunk cfg 1344 1 :=
  Fast.Band.valid (r:=15) (k:=10) (s:=1) (by decide +kernel)
theorem rows1345 : Fast.Chunk cfg 1345 1 :=
  Fast.Band.valid (r:=15) (k:=11) (s:=1) (by decide +kernel)
theorem rows1346 : Fast.Chunk cfg 1346 1 :=
  Fast.Band.valid (r:=15) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
