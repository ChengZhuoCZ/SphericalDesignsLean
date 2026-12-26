import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows533 : Fast.Chunk cfg 533 2 :=
  Fast.Band.valid (r:=9) (k:=60) (s:=2) (by decide +kernel)
theorem rows535 : Fast.Chunk cfg 535 2 :=
  Fast.Band.valid (r:=9) (k:=64) (s:=2) (by decide +kernel)
theorem rows537 : Fast.Chunk cfg 537 2 :=
  Fast.Band.valid (r:=9) (k:=68) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143
