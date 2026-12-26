import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1167 : Fast.Chunk cfg 1167 1 :=
  Fast.Band.valid (r:=11) (k:=13) (s:=1) (by decide +kernel)
theorem rows1168 : Fast.Chunk cfg 1168 1 :=
  Fast.Band.valid (r:=11) (k:=14) (s:=1) (by decide +kernel)
theorem rows1169 : Fast.Chunk cfg 1169 1 :=
  Fast.Band.valid (r:=11) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
