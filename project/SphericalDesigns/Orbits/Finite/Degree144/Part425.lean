import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1275 : Fast.Chunk cfg 1275 1 :=
  Fast.Band.valid (r:=13) (k:=15) (s:=1) (by decide +kernel)
theorem rows1276 : Fast.Chunk cfg 1276 1 :=
  Fast.Band.valid (r:=13) (k:=16) (s:=1) (by decide +kernel)
theorem rows1277 : Fast.Chunk cfg 1277 1 :=
  Fast.Band.valid (r:=13) (k:=17) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
