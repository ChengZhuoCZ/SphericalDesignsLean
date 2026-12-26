import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows486 : Fast.Chunk cfg 486 1 :=
  Fast.Band.valid (r:=3) (k:=64) (s:=1) (by decide +kernel)
theorem rows487 : Fast.Chunk cfg 487 1 :=
  Fast.Band.valid (r:=3) (k:=65) (s:=1) (by decide +kernel)
theorem rows488 : Fast.Chunk cfg 488 1 :=
  Fast.Band.valid (r:=3) (k:=66) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
