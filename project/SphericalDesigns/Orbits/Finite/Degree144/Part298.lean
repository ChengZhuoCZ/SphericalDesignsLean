import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows894 : Fast.Chunk cfg 894 1 :=
  Fast.Band.valid (r:=7) (k:=48) (s:=1) (by decide +kernel)
theorem rows895 : Fast.Chunk cfg 895 1 :=
  Fast.Band.valid (r:=7) (k:=49) (s:=1) (by decide +kernel)
theorem rows896 : Fast.Chunk cfg 896 1 :=
  Fast.Band.valid (r:=7) (k:=50) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
