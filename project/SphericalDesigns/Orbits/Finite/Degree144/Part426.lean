import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1278 : Fast.Chunk cfg 1278 1 :=
  Fast.Band.valid (r:=13) (k:=18) (s:=1) (by decide +kernel)
theorem rows1279 : Fast.Chunk cfg 1279 1 :=
  Fast.Band.valid (r:=13) (k:=19) (s:=1) (by decide +kernel)
theorem rows1280 : Fast.Chunk cfg 1280 1 :=
  Fast.Band.valid (r:=13) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
