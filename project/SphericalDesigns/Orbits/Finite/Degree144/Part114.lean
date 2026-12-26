import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows342 : Fast.Chunk cfg 342 1 :=
  Fast.Band.valid (r:=2) (k:=61) (s:=1) (by decide +kernel)
theorem rows343 : Fast.Chunk cfg 343 1 :=
  Fast.Band.valid (r:=2) (k:=62) (s:=1) (by decide +kernel)
theorem rows344 : Fast.Chunk cfg 344 1 :=
  Fast.Band.valid (r:=2) (k:=63) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
