import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows831 : Fast.Chunk cfg 831 1 :=
  Fast.Band.valid (r:=6) (k:=82) (s:=1) (by decide +kernel)
theorem rows832 : Fast.Chunk cfg 832 1 :=
  Fast.Band.valid (r:=6) (k:=83) (s:=1) (by decide +kernel)
theorem rows833 : Fast.Chunk cfg 833 1 :=
  Fast.Band.valid (r:=6) (k:=84) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
