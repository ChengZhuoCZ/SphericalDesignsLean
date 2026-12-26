import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows144 : Fast.Chunk cfg 144 1 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=1) (by decide +kernel)
theorem rows145 : Fast.Chunk cfg 145 1 :=
  Fast.Band.valid (r:=1) (k:=1) (s:=1) (by decide +kernel)
theorem rows146 : Fast.Chunk cfg 146 1 :=
  Fast.Band.valid (r:=1) (k:=2) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
