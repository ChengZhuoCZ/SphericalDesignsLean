import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows635 : Fast.Chunk cfg 635 2 :=
  Fast.Band.valid (r:=8) (k:=4) (s:=1) (by decide +kernel)
theorem rows637 : Fast.Chunk cfg 637 2 :=
  Fast.Band.valid (r:=8) (k:=6) (s:=1) (by decide +kernel)
theorem rows639 : Fast.Chunk cfg 639 2 :=
  Fast.Band.valid (r:=8) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
