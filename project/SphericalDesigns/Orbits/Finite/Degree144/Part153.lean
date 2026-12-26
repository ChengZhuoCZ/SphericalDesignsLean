import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows459 : Fast.Chunk cfg 459 1 :=
  Fast.Band.valid (r:=3) (k:=49) (s:=1) (by decide +kernel)
theorem rows460 : Fast.Chunk cfg 460 1 :=
  Fast.Band.valid (r:=3) (k:=50) (s:=1) (by decide +kernel)
theorem rows461 : Fast.Chunk cfg 461 1 :=
  Fast.Band.valid (r:=3) (k:=51) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
