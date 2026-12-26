import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1173 : Fast.Chunk cfg 1173 1 :=
  Fast.Band.valid (r:=11) (k:=19) (s:=1) (by decide +kernel)
theorem rows1174 : Fast.Chunk cfg 1174 1 :=
  Fast.Band.valid (r:=11) (k:=20) (s:=1) (by decide +kernel)
theorem rows1175 : Fast.Chunk cfg 1175 1 :=
  Fast.Band.valid (r:=11) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
