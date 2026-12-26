import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows999 : Fast.Chunk cfg 999 1 :=
  Fast.Band.valid (r:=8) (k:=64) (s:=1) (by decide +kernel)
theorem rows1000 : Fast.Chunk cfg 1000 1 :=
  Fast.Band.valid (r:=8) (k:=65) (s:=1) (by decide +kernel)
theorem rows1001 : Fast.Chunk cfg 1001 1 :=
  Fast.Band.valid (r:=8) (k:=66) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
