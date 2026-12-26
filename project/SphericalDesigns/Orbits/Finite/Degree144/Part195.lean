import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows585 : Fast.Chunk cfg 585 1 :=
  Fast.Band.valid (r:=4) (k:=54) (s:=1) (by decide +kernel)
theorem rows586 : Fast.Chunk cfg 586 1 :=
  Fast.Band.valid (r:=4) (k:=55) (s:=1) (by decide +kernel)
theorem rows587 : Fast.Chunk cfg 587 1 :=
  Fast.Band.valid (r:=4) (k:=56) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
