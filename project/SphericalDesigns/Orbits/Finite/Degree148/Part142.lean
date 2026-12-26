import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows426 : Fast.Chunk cfg 426 1 :=
  Fast.Band.valid (r:=3) (k:=10) (s:=1) (by decide +kernel)
theorem rows427 : Fast.Chunk cfg 427 1 :=
  Fast.Band.valid (r:=3) (k:=11) (s:=1) (by decide +kernel)
theorem rows428 : Fast.Chunk cfg 428 1 :=
  Fast.Band.valid (r:=3) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
