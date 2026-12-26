import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows765 : Fast.Chunk cfg 765 1 :=
  Fast.Band.valid (r:=6) (k:=16) (s:=1) (by decide +kernel)
theorem rows766 : Fast.Chunk cfg 766 1 :=
  Fast.Band.valid (r:=6) (k:=17) (s:=1) (by decide +kernel)
theorem rows767 : Fast.Chunk cfg 767 1 :=
  Fast.Band.valid (r:=6) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
