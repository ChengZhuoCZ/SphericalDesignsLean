import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1320 : Fast.Chunk cfg 1320 1 :=
  Fast.Band.valid (r:=14) (k:=19) (s:=1) (by decide +kernel)
theorem rows1321 : Fast.Chunk cfg 1321 1 :=
  Fast.Band.valid (r:=14) (k:=20) (s:=1) (by decide +kernel)
theorem rows1322 : Fast.Chunk cfg 1322 1 :=
  Fast.Band.valid (r:=14) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
