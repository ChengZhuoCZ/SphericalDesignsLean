import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1326 : Fast.Chunk cfg 1326 1 :=
  Fast.Band.valid (r:=14) (k:=25) (s:=1) (by decide +kernel)
theorem rows1327 : Fast.Chunk cfg 1327 1 :=
  Fast.Band.valid (r:=14) (k:=26) (s:=1) (by decide +kernel)
theorem rows1328 : Fast.Chunk cfg 1328 1 :=
  Fast.Band.valid (r:=14) (k:=27) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
