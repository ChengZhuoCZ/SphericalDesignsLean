import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1158 : Fast.Chunk cfg 1158 1 :=
  Fast.Band.valid (r:=11) (k:=4) (s:=1) (by decide +kernel)
theorem rows1159 : Fast.Chunk cfg 1159 1 :=
  Fast.Band.valid (r:=11) (k:=5) (s:=1) (by decide +kernel)
theorem rows1160 : Fast.Chunk cfg 1160 1 :=
  Fast.Band.valid (r:=11) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
