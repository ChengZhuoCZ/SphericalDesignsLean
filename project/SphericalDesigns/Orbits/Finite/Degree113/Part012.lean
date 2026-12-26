import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows107 : Fast.Chunk cfg 107 3 :=
  Fast.Band.valid (r:=1) (k:=102) (s:=2) (by decide +kernel)
theorem rows110 : Fast.Chunk cfg 110 3 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=2) (by decide +kernel)
theorem rows113 : Fast.Chunk cfg 113 3 :=
  Fast.Band.valid (r:=2) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
