import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows419 : Fast.Chunk cfg 419 2 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=2) (by decide +kernel)
theorem rows421 : Fast.Chunk cfg 421 2 :=
  Fast.Band.valid (r:=7) (k:=4) (s:=2) (by decide +kernel)
theorem rows423 : Fast.Chunk cfg 423 2 :=
  Fast.Band.valid (r:=7) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143
