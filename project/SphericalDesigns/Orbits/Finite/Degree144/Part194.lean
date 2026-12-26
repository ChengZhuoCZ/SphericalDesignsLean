import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows582 : Fast.Chunk cfg 582 1 :=
  Fast.Band.valid (r:=4) (k:=51) (s:=1) (by decide +kernel)
theorem rows583 : Fast.Chunk cfg 583 1 :=
  Fast.Band.valid (r:=4) (k:=52) (s:=1) (by decide +kernel)
theorem rows584 : Fast.Chunk cfg 584 1 :=
  Fast.Band.valid (r:=4) (k:=53) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
