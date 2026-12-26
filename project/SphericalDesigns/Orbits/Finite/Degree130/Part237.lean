import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows711 : Fast.Chunk cfg 711 1 :=
  Fast.Band.valid (r:=7) (k:=5) (s:=1) (by decide +kernel)
theorem rows712 : Fast.Chunk cfg 712 1 :=
  Fast.Band.valid (r:=7) (k:=6) (s:=1) (by decide +kernel)
theorem rows713 : Fast.Chunk cfg 713 1 :=
  Fast.Band.valid (r:=7) (k:=7) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
