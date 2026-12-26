import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows792 : Fast.Chunk cfg 792 1 :=
  Fast.Band.valid (r:=19) (k:=28) (s:=2) (by decide +kernel)
theorem rows793 : Fast.Chunk cfg 793 1 :=
  Fast.Band.valid (r:=19) (k:=30) (s:=2) (by decide +kernel)
theorem rows794 : Fast.Chunk cfg 794 1 :=
  Fast.Band.valid (r:=19) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
