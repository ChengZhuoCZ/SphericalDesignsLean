import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1125 : Fast.Chunk cfg 1125 1 :=
  Fast.Band.valid (r:=10) (k:=36) (s:=1) (by decide +kernel)
theorem rows1126 : Fast.Chunk cfg 1126 1 :=
  Fast.Band.valid (r:=10) (k:=37) (s:=1) (by decide +kernel)
theorem rows1127 : Fast.Chunk cfg 1127 1 :=
  Fast.Band.valid (r:=10) (k:=38) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
