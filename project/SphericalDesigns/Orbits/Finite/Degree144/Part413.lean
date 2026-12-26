import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1239 : Fast.Chunk cfg 1239 1 :=
  Fast.Band.valid (r:=12) (k:=28) (s:=1) (by decide +kernel)
theorem rows1240 : Fast.Chunk cfg 1240 1 :=
  Fast.Band.valid (r:=12) (k:=29) (s:=1) (by decide +kernel)
theorem rows1241 : Fast.Chunk cfg 1241 1 :=
  Fast.Band.valid (r:=12) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
