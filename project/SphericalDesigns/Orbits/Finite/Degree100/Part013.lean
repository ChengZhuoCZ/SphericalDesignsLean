import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows115 : Fast.Chunk cfg 115 3 :=
  Fast.Band.valid (r:=1) (k:=15) (s:=1) (by decide +kernel)
theorem rows118 : Fast.Chunk cfg 118 3 :=
  Fast.Band.valid (r:=1) (k:=18) (s:=1) (by decide +kernel)
theorem rows121 : Fast.Chunk cfg 121 3 :=
  Fast.Band.valid (r:=1) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100
