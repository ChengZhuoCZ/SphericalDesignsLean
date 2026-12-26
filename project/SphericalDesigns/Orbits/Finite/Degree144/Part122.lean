import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows366 : Fast.Chunk cfg 366 1 :=
  Fast.Band.valid (r:=2) (k:=85) (s:=1) (by decide +kernel)
theorem rows367 : Fast.Chunk cfg 367 1 :=
  Fast.Band.valid (r:=2) (k:=86) (s:=1) (by decide +kernel)
theorem rows368 : Fast.Chunk cfg 368 1 :=
  Fast.Band.valid (r:=2) (k:=87) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
