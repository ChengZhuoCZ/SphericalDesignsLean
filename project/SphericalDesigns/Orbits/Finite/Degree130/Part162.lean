import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows486 : Fast.Chunk cfg 486 1 :=
  Fast.Band.valid (r:=4) (k:=23) (s:=1) (by decide +kernel)
theorem rows487 : Fast.Chunk cfg 487 1 :=
  Fast.Band.valid (r:=4) (k:=24) (s:=1) (by decide +kernel)
theorem rows488 : Fast.Chunk cfg 488 1 :=
  Fast.Band.valid (r:=4) (k:=25) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
