import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows395 : Fast.Chunk cfg 395 2 :=
  Fast.Band.valid (r:=7) (k:=8) (s:=2) (by decide +kernel)
theorem rows397 : Fast.Chunk cfg 397 2 :=
  Fast.Band.valid (r:=7) (k:=12) (s:=2) (by decide +kernel)
theorem rows399 : Fast.Chunk cfg 399 2 :=
  Fast.Band.valid (r:=7) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
