import SphericalDesigns.Orbits.Finite.Degree083.Inputs

namespace SphericalDesigns.Orbits.Degree083
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows0 : Fast.Chunk cfg 0 10 :=
  Fast.Band.valid (r:=0) (k:=2) (s:=2) (by decide +kernel)
theorem rows10 : Fast.Chunk cfg 10 10 :=
  Fast.Band.valid (r:=0) (k:=22) (s:=2) (by decide +kernel)
theorem rows20 : Fast.Chunk cfg 20 10 :=
  Fast.Band.valid (r:=0) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree083
