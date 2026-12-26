import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows713 : Fast.Chunk cfg 713 2 :=
  Fast.Band.valid (r:=8) (k:=34) (s:=1) (by decide +kernel)
theorem rows715 : Fast.Chunk cfg 715 2 :=
  Fast.Band.valid (r:=8) (k:=36) (s:=1) (by decide +kernel)
theorem rows717 : Fast.Chunk cfg 717 2 :=
  Fast.Band.valid (r:=8) (k:=38) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112
