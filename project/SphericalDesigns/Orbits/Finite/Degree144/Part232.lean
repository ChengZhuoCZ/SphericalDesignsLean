import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows696 : Fast.Chunk cfg 696 1 :=
  Fast.Band.valid (r:=5) (k:=52) (s:=1) (by decide +kernel)
theorem rows697 : Fast.Chunk cfg 697 1 :=
  Fast.Band.valid (r:=5) (k:=53) (s:=1) (by decide +kernel)
theorem rows698 : Fast.Chunk cfg 698 1 :=
  Fast.Band.valid (r:=5) (k:=54) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
