import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1206 : Fast.Chunk cfg 1206 1 :=
  Fast.Band.valid (r:=11) (k:=52) (s:=1) (by decide +kernel)
theorem rows1207 : Fast.Chunk cfg 1207 1 :=
  Fast.Band.valid (r:=11) (k:=53) (s:=1) (by decide +kernel)
theorem rows1208 : Fast.Chunk cfg 1208 1 :=
  Fast.Band.valid (r:=11) (k:=54) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
