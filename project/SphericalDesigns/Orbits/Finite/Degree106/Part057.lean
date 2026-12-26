import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows340 : Fast.Chunk cfg 340 2 :=
  Fast.Band.valid (r:=3) (k:=44) (s:=1) (by decide +kernel)
theorem rows342 : Fast.Chunk cfg 342 2 :=
  Fast.Band.valid (r:=3) (k:=46) (s:=1) (by decide +kernel)
theorem rows344 : Fast.Chunk cfg 344 2 :=
  Fast.Band.valid (r:=3) (k:=48) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
