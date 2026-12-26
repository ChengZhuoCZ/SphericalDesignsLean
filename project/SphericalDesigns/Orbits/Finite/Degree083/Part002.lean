import SphericalDesigns.Orbits.Finite.Degree083.Inputs

namespace SphericalDesigns.Orbits.Degree083
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows51 : Fast.Chunk cfg 51 10 :=
  Fast.Band.valid (r:=1) (k:=20) (s:=2) (by decide +kernel)
theorem rows61 : Fast.Chunk cfg 61 10 :=
  Fast.Band.valid (r:=1) (k:=40) (s:=2) (by decide +kernel)
theorem rows71 : Fast.Chunk cfg 71 8 :=
  Fast.Band.valid (r:=1) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree083
