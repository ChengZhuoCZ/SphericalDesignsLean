import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows396 : Fast.Chunk cfg 396 1 :=
  Fast.Band.valid (r:=2) (k:=115) (s:=1) (by decide +kernel)
theorem rows397 : Fast.Chunk cfg 397 1 :=
  Fast.Band.valid (r:=2) (k:=116) (s:=1) (by decide +kernel)
theorem rows398 : Fast.Chunk cfg 398 1 :=
  Fast.Band.valid (r:=2) (k:=117) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
