import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows419 : Fast.Chunk cfg 419 2 :=
  Fast.Band.valid (r:=7) (k:=56) (s:=2) (by decide +kernel)
theorem rows421 : Fast.Chunk cfg 421 2 :=
  Fast.Band.valid (r:=7) (k:=60) (s:=2) (by decide +kernel)
theorem rows423 : Fast.Chunk cfg 423 2 :=
  Fast.Band.valid (r:=7) (k:=64) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
