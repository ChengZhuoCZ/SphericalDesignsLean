import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows340 : Fast.Chunk cfg 340 2 :=
  Fast.Band.valid (r:=5) (k:=32) (s:=2) (by decide +kernel)
theorem rows342 : Fast.Chunk cfg 342 2 :=
  Fast.Band.valid (r:=5) (k:=36) (s:=2) (by decide +kernel)
theorem rows344 : Fast.Chunk cfg 344 2 :=
  Fast.Band.valid (r:=5) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
