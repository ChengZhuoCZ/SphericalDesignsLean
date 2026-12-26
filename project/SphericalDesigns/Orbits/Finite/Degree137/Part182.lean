import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows546 : Fast.Chunk cfg 546 1 :=
  Fast.Band.valid (r:=9) (k:=68) (s:=2) (by decide +kernel)
theorem rows547 : Fast.Chunk cfg 547 1 :=
  Fast.Band.valid (r:=9) (k:=70) (s:=2) (by decide +kernel)
theorem rows548 : Fast.Chunk cfg 548 1 :=
  Fast.Band.valid (r:=9) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
