import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows843 : Fast.Chunk cfg 843 1 :=
  Fast.Band.valid (r:=6) (k:=94) (s:=1) (by decide +kernel)
theorem rows844 : Fast.Chunk cfg 844 1 :=
  Fast.Band.valid (r:=6) (k:=95) (s:=1) (by decide +kernel)
theorem rows845 : Fast.Chunk cfg 845 1 :=
  Fast.Band.valid (r:=6) (k:=96) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
