import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1140 : Fast.Chunk cfg 1140 1 :=
  Fast.Band.valid (r:=10) (k:=51) (s:=1) (by decide +kernel)
theorem rows1141 : Fast.Chunk cfg 1141 1 :=
  Fast.Band.valid (r:=10) (k:=52) (s:=1) (by decide +kernel)
theorem rows1142 : Fast.Chunk cfg 1142 1 :=
  Fast.Band.valid (r:=10) (k:=53) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
