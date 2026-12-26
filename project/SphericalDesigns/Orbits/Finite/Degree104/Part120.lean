import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows711 : Fast.Chunk cfg 711 2 :=
  Fast.Band.valid (r:=10) (k:=22) (s:=1) (by decide +kernel)
theorem rows713 : Fast.Chunk cfg 713 1 :=
  Fast.Band.valid (r:=10) (k:=24) (s:=1) (by decide +kernel)
theorem rows714 : Fast.Chunk cfg 714 2 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104
