import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows243 : Fast.Chunk cfg 243 1 :=
  Fast.Band.valid (r:=1) (k:=99) (s:=1) (by decide +kernel)
theorem rows244 : Fast.Chunk cfg 244 1 :=
  Fast.Band.valid (r:=1) (k:=100) (s:=1) (by decide +kernel)
theorem rows245 : Fast.Chunk cfg 245 1 :=
  Fast.Band.valid (r:=1) (k:=101) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
