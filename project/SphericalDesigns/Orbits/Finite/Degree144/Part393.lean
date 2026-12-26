import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1179 : Fast.Chunk cfg 1179 1 :=
  Fast.Band.valid (r:=11) (k:=25) (s:=1) (by decide +kernel)
theorem rows1180 : Fast.Chunk cfg 1180 1 :=
  Fast.Band.valid (r:=11) (k:=26) (s:=1) (by decide +kernel)
theorem rows1181 : Fast.Chunk cfg 1181 1 :=
  Fast.Band.valid (r:=11) (k:=27) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
