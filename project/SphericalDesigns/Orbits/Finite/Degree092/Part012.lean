import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows107 : Fast.Chunk cfg 107 3 :=
  Fast.Band.valid (r:=1) (k:=15) (s:=1) (by decide +kernel)
theorem rows110 : Fast.Chunk cfg 110 3 :=
  Fast.Band.valid (r:=1) (k:=18) (s:=1) (by decide +kernel)
theorem rows113 : Fast.Chunk cfg 113 3 :=
  Fast.Band.valid (r:=1) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
