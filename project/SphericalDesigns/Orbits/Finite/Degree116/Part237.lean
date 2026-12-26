import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows711 : Fast.Chunk cfg 711 1 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=1) (by decide +kernel)
theorem rows712 : Fast.Chunk cfg 712 1 :=
  Fast.Band.valid (r:=8) (k:=1) (s:=1) (by decide +kernel)
theorem rows713 : Fast.Chunk cfg 713 1 :=
  Fast.Band.valid (r:=8) (k:=2) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116
