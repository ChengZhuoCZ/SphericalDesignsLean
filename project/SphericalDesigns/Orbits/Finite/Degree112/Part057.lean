import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows340 : Fast.Chunk cfg 340 2 :=
  Fast.Band.valid (r:=3) (k:=26) (s:=1) (by decide +kernel)
theorem rows342 : Fast.Chunk cfg 342 2 :=
  Fast.Band.valid (r:=3) (k:=28) (s:=1) (by decide +kernel)
theorem rows344 : Fast.Chunk cfg 344 2 :=
  Fast.Band.valid (r:=3) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112
