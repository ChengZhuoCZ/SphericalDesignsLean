import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows660 : Fast.Chunk cfg 660 2 :=
  Fast.Band.valid (r:=7) (k:=24) (s:=1) (by decide +kernel)
theorem rows662 : Fast.Chunk cfg 662 2 :=
  Fast.Band.valid (r:=7) (k:=26) (s:=1) (by decide +kernel)
theorem rows664 : Fast.Chunk cfg 664 2 :=
  Fast.Band.valid (r:=7) (k:=28) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
