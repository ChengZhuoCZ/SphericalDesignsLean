import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1203 : Fast.Chunk cfg 1203 1 :=
  Fast.Band.valid (r:=11) (k:=49) (s:=1) (by decide +kernel)
theorem rows1204 : Fast.Chunk cfg 1204 1 :=
  Fast.Band.valid (r:=11) (k:=50) (s:=1) (by decide +kernel)
theorem rows1205 : Fast.Chunk cfg 1205 1 :=
  Fast.Band.valid (r:=11) (k:=51) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
