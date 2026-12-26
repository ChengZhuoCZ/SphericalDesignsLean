import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows804 : Fast.Chunk cfg 804 1 :=
  Fast.Band.valid (r:=6) (k:=55) (s:=1) (by decide +kernel)
theorem rows805 : Fast.Chunk cfg 805 1 :=
  Fast.Band.valid (r:=6) (k:=56) (s:=1) (by decide +kernel)
theorem rows806 : Fast.Chunk cfg 806 1 :=
  Fast.Band.valid (r:=6) (k:=57) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
