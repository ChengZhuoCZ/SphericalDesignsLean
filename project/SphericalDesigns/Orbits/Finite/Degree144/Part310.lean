import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows930 : Fast.Chunk cfg 930 1 :=
  Fast.Band.valid (r:=7) (k:=84) (s:=1) (by decide +kernel)
theorem rows931 : Fast.Chunk cfg 931 1 :=
  Fast.Band.valid (r:=7) (k:=85) (s:=1) (by decide +kernel)
theorem rows932 : Fast.Chunk cfg 932 1 :=
  Fast.Band.valid (r:=7) (k:=86) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
