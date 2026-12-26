import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1362 : Fast.Chunk cfg 1362 1 :=
  Fast.Band.valid (r:=16) (k:=3) (s:=1) (by decide +kernel)
theorem rows1363 : Fast.Chunk cfg 1363 1 :=
  Fast.Band.valid (r:=16) (k:=4) (s:=1) (by decide +kernel)
theorem rows1364 : Fast.Chunk cfg 1364 1 :=
  Fast.Band.valid (r:=16) (k:=5) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
