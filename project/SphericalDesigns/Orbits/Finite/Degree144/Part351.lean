import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1053 : Fast.Chunk cfg 1053 1 :=
  Fast.Band.valid (r:=9) (k:=37) (s:=1) (by decide +kernel)
theorem rows1054 : Fast.Chunk cfg 1054 1 :=
  Fast.Band.valid (r:=9) (k:=38) (s:=1) (by decide +kernel)
theorem rows1055 : Fast.Chunk cfg 1055 1 :=
  Fast.Band.valid (r:=9) (k:=39) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
