import SphericalDesigns.Orbits.Finite.Degree073.Inputs

namespace SphericalDesigns.Orbits.Degree073
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows57 : Fast.Chunk cfg 57 7 :=
  Fast.Band.valid (r:=1) (k:=42) (s:=2) (by decide +kernel)
theorem rows64 : Fast.Chunk cfg 64 7 :=
  Fast.Band.valid (r:=1) (k:=56) (s:=2) (by decide +kernel)
theorem rows71 : Fast.Chunk cfg 71 7 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree073
