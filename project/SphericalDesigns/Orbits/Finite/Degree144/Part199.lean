import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows597 : Fast.Chunk cfg 597 1 :=
  Fast.Band.valid (r:=4) (k:=66) (s:=1) (by decide +kernel)
theorem rows598 : Fast.Chunk cfg 598 1 :=
  Fast.Band.valid (r:=4) (k:=67) (s:=1) (by decide +kernel)
theorem rows599 : Fast.Chunk cfg 599 1 :=
  Fast.Band.valid (r:=4) (k:=68) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
