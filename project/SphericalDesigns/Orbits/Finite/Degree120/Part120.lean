import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows713 : Fast.Chunk cfg 713 2 :=
  Fast.Band.valid (r:=8) (k:=26) (s:=1) (by decide +kernel)
theorem rows715 : Fast.Chunk cfg 715 2 :=
  Fast.Band.valid (r:=8) (k:=28) (s:=1) (by decide +kernel)
theorem rows717 : Fast.Chunk cfg 717 2 :=
  Fast.Band.valid (r:=8) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
