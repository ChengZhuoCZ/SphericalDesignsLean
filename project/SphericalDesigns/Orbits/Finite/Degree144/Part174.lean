import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows522 : Fast.Chunk cfg 522 1 :=
  Fast.Band.valid (r:=3) (k:=112) (s:=1) (by decide +kernel)
theorem rows523 : Fast.Chunk cfg 523 1 :=
  Fast.Band.valid (r:=3) (k:=113) (s:=1) (by decide +kernel)
theorem rows524 : Fast.Chunk cfg 524 1 :=
  Fast.Band.valid (r:=3) (k:=114) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
