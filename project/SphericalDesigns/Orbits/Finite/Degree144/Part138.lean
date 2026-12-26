import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows414 : Fast.Chunk cfg 414 1 :=
  Fast.Band.valid (r:=3) (k:=4) (s:=1) (by decide +kernel)
theorem rows415 : Fast.Chunk cfg 415 1 :=
  Fast.Band.valid (r:=3) (k:=5) (s:=1) (by decide +kernel)
theorem rows416 : Fast.Chunk cfg 416 1 :=
  Fast.Band.valid (r:=3) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
