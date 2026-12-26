import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows531 : Fast.Chunk cfg 531 1 :=
  Fast.Band.valid (r:=4) (k:=28) (s:=1) (by decide +kernel)
theorem rows532 : Fast.Chunk cfg 532 1 :=
  Fast.Band.valid (r:=4) (k:=29) (s:=1) (by decide +kernel)
theorem rows533 : Fast.Chunk cfg 533 1 :=
  Fast.Band.valid (r:=4) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140
