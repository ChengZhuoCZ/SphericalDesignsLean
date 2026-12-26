import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows633 : Fast.Chunk cfg 633 1 :=
  Fast.Band.valid (r:=12) (k:=8) (s:=2) (by decide +kernel)
theorem rows634 : Fast.Chunk cfg 634 1 :=
  Fast.Band.valid (r:=12) (k:=10) (s:=2) (by decide +kernel)
theorem rows635 : Fast.Chunk cfg 635 1 :=
  Fast.Band.valid (r:=12) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
