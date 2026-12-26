import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows707 : Fast.Chunk cfg 707 2 :=
  Fast.Band.valid (r:=8) (k:=12) (s:=1) (by decide +kernel)
theorem rows709 : Fast.Chunk cfg 709 2 :=
  Fast.Band.valid (r:=8) (k:=14) (s:=1) (by decide +kernel)
theorem rows711 : Fast.Chunk cfg 711 2 :=
  Fast.Band.valid (r:=8) (k:=16) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
