import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows711 : Fast.Chunk cfg 711 1 :=
  Fast.Band.valid (r:=11) (k:=82) (s:=2) (by decide +kernel)
theorem rows712 : Fast.Chunk cfg 712 1 :=
  Fast.Band.valid (r:=11) (k:=84) (s:=2) (by decide +kernel)
theorem rows713 : Fast.Chunk cfg 713 1 :=
  Fast.Band.valid (r:=11) (k:=86) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
