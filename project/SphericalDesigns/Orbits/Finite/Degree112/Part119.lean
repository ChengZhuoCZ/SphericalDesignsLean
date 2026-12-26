import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows707 : Fast.Chunk cfg 707 2 :=
  Fast.Band.valid (r:=8) (k:=28) (s:=1) (by decide +kernel)
theorem rows709 : Fast.Chunk cfg 709 2 :=
  Fast.Band.valid (r:=8) (k:=30) (s:=1) (by decide +kernel)
theorem rows711 : Fast.Chunk cfg 711 2 :=
  Fast.Band.valid (r:=8) (k:=32) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112
