import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows486 : Fast.Chunk cfg 486 1 :=
  Fast.Band.valid (r:=4) (k:=43) (s:=1) (by decide +kernel)
theorem rows487 : Fast.Chunk cfg 487 1 :=
  Fast.Band.valid (r:=4) (k:=44) (s:=1) (by decide +kernel)
theorem rows488 : Fast.Chunk cfg 488 1 :=
  Fast.Band.valid (r:=4) (k:=45) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
