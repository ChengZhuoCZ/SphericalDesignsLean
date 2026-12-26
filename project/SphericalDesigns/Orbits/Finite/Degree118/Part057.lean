import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows340 : Fast.Chunk cfg 340 2 :=
  Fast.Band.valid (r:=3) (k:=14) (s:=1) (by decide +kernel)
theorem rows342 : Fast.Chunk cfg 342 2 :=
  Fast.Band.valid (r:=3) (k:=16) (s:=1) (by decide +kernel)
theorem rows344 : Fast.Chunk cfg 344 2 :=
  Fast.Band.valid (r:=3) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
