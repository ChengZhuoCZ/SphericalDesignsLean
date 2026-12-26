import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows489 : Fast.Chunk cfg 489 1 :=
  Fast.Band.valid (r:=3) (k:=79) (s:=1) (by decide +kernel)
theorem rows490 : Fast.Chunk cfg 490 1 :=
  Fast.Band.valid (r:=3) (k:=80) (s:=1) (by decide +kernel)
theorem rows491 : Fast.Chunk cfg 491 1 :=
  Fast.Band.valid (r:=3) (k:=81) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
