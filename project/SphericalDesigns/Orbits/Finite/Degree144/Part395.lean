import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1185 : Fast.Chunk cfg 1185 1 :=
  Fast.Band.valid (r:=11) (k:=31) (s:=1) (by decide +kernel)
theorem rows1186 : Fast.Chunk cfg 1186 1 :=
  Fast.Band.valid (r:=11) (k:=32) (s:=1) (by decide +kernel)
theorem rows1187 : Fast.Chunk cfg 1187 1 :=
  Fast.Band.valid (r:=11) (k:=33) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
