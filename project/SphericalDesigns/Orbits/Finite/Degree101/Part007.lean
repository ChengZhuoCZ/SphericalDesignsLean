import SphericalDesigns.Orbits.Finite.Degree101.Inputs

namespace SphericalDesigns.Orbits.Degree101
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows158 : Fast.Chunk cfg 158 8 :=
  Fast.Band.valid (r:=3) (k:=48) (s:=2) (by decide +kernel)
theorem rows166 : Fast.Chunk cfg 166 1 :=
  Fast.Band.valid (r:=3) (k:=64) (s:=2) (by decide +kernel)
theorem rows167 : Fast.Chunk cfg 167 8 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree101
