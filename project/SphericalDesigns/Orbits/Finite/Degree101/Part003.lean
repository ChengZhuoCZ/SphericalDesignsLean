import SphericalDesigns.Orbits.Finite.Degree101.Inputs

namespace SphericalDesigns.Orbits.Degree101
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows66 : Fast.Chunk cfg 66 8 :=
  Fast.Band.valid (r:=1) (k:=32) (s:=2) (by decide +kernel)
theorem rows74 : Fast.Chunk cfg 74 8 :=
  Fast.Band.valid (r:=1) (k:=48) (s:=2) (by decide +kernel)
theorem rows82 : Fast.Chunk cfg 82 8 :=
  Fast.Band.valid (r:=1) (k:=64) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree101
