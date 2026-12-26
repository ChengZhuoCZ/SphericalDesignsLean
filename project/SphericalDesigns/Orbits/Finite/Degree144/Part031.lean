import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows93 : Fast.Chunk cfg 93 1 :=
  Fast.Band.valid (r:=0) (k:=94) (s:=1) (by decide +kernel)
theorem rows94 : Fast.Chunk cfg 94 1 :=
  Fast.Band.valid (r:=0) (k:=95) (s:=1) (by decide +kernel)
theorem rows95 : Fast.Chunk cfg 95 1 :=
  Fast.Band.valid (r:=0) (k:=96) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
