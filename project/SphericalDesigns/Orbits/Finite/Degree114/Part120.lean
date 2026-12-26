import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows713 : Fast.Chunk cfg 713 2 :=
  Fast.Band.valid (r:=8) (k:=18) (s:=1) (by decide +kernel)
theorem rows715 : Fast.Chunk cfg 715 2 :=
  Fast.Band.valid (r:=8) (k:=20) (s:=1) (by decide +kernel)
theorem rows717 : Fast.Chunk cfg 717 2 :=
  Fast.Band.valid (r:=8) (k:=22) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
