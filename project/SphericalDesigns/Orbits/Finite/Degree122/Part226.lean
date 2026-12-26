import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows678 : Fast.Chunk cfg 678 1 :=
  Fast.Band.valid (r:=6) (k:=61) (s:=1) (by decide +kernel)
theorem rows679 : Fast.Chunk cfg 679 1 :=
  Fast.Band.valid (r:=6) (k:=62) (s:=1) (by decide +kernel)
theorem rows680 : Fast.Chunk cfg 680 1 :=
  Fast.Band.valid (r:=6) (k:=63) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
