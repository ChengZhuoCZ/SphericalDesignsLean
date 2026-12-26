import SphericalDesigns.Orbits.Finite.Degree129.Inputs

namespace SphericalDesigns.Orbits.Degree129
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows115 : Fast.Chunk cfg 115 3 :=
  Fast.Band.valid (r:=1) (k:=102) (s:=2) (by decide +kernel)
theorem rows118 : Fast.Chunk cfg 118 3 :=
  Fast.Band.valid (r:=1) (k:=108) (s:=2) (by decide +kernel)
theorem rows121 : Fast.Chunk cfg 121 3 :=
  Fast.Band.valid (r:=1) (k:=114) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree129
