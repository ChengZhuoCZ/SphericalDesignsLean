import SphericalDesigns.Orbits.Finite.Degree081.Inputs

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows15 : Fast.Chunk cfg 15 5 :=
  Fast.Band.valid (r:=0) (k:=32) (s:=2) (by decide +kernel)
theorem rows20 : Fast.Chunk cfg 20 5 :=
  Fast.Band.valid (r:=0) (k:=42) (s:=2) (by decide +kernel)
theorem rows25 : Fast.Chunk cfg 25 5 :=
  Fast.Band.valid (r:=0) (k:=52) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree081
