import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows792 : Fast.Chunk cfg 792 1 :=
  Fast.Band.valid (r:=18) (k:=20) (s:=2) (by decide +kernel)
theorem rows793 : Fast.Chunk cfg 793 1 :=
  Fast.Band.valid (r:=18) (k:=22) (s:=2) (by decide +kernel)
theorem rows794 : Fast.Chunk cfg 794 1 :=
  Fast.Band.valid (r:=18) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
