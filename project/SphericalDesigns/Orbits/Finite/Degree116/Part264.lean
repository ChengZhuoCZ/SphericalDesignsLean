import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows792 : Fast.Chunk cfg 792 1 :=
  Fast.Band.valid (r:=9) (k:=28) (s:=1) (by decide +kernel)
theorem rows793 : Fast.Chunk cfg 793 1 :=
  Fast.Band.valid (r:=9) (k:=29) (s:=1) (by decide +kernel)
theorem rows794 : Fast.Chunk cfg 794 1 :=
  Fast.Band.valid (r:=9) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116
