import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows624 : Fast.Chunk cfg 624 2 :=
  Fast.Band.valid (r:=7) (k:=44) (s:=1) (by decide +kernel)
theorem rows626 : Fast.Chunk cfg 626 2 :=
  Fast.Band.valid (r:=7) (k:=46) (s:=1) (by decide +kernel)
theorem rows628 : Fast.Chunk cfg 628 2 :=
  Fast.Band.valid (r:=7) (k:=48) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
