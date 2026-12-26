import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1086 : Fast.Chunk cfg 1086 1 :=
  Fast.Band.valid (r:=9) (k:=70) (s:=1) (by decide +kernel)
theorem rows1087 : Fast.Chunk cfg 1087 1 :=
  Fast.Band.valid (r:=9) (k:=71) (s:=1) (by decide +kernel)
theorem rows1088 : Fast.Chunk cfg 1088 1 :=
  Fast.Band.valid (r:=9) (k:=72) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
