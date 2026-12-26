import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows651 : Fast.Chunk cfg 651 1 :=
  Fast.Band.valid (r:=10) (k:=64) (s:=2) (by decide +kernel)
theorem rows652 : Fast.Chunk cfg 652 1 :=
  Fast.Band.valid (r:=10) (k:=66) (s:=2) (by decide +kernel)
theorem rows653 : Fast.Chunk cfg 653 1 :=
  Fast.Band.valid (r:=10) (k:=68) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
