import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows27 : Fast.Chunk cfg 27 1 :=
  Fast.Band.valid (r:=0) (k:=28) (s:=1) (by decide +kernel)
theorem rows28 : Fast.Chunk cfg 28 1 :=
  Fast.Band.valid (r:=0) (k:=29) (s:=1) (by decide +kernel)
theorem rows29 : Fast.Chunk cfg 29 1 :=
  Fast.Band.valid (r:=0) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
