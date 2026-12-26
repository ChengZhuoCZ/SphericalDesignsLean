import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows393 : Fast.Chunk cfg 393 2 :=
  Fast.Band.valid (r:=4) (k:=10) (s:=1) (by decide +kernel)
theorem rows395 : Fast.Chunk cfg 395 2 :=
  Fast.Band.valid (r:=4) (k:=12) (s:=1) (by decide +kernel)
theorem rows397 : Fast.Chunk cfg 397 2 :=
  Fast.Band.valid (r:=4) (k:=14) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110
