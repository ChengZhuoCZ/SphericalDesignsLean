import SphericalDesigns.Orbits.Finite.Degree073.Inputs

namespace SphericalDesigns.Orbits.Degree073
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows230 : Fast.Chunk cfg 230 7 :=
  Fast.Band.valid (r:=7) (k:=28) (s:=2) (by decide +kernel)
theorem rows237 : Fast.Chunk cfg 237 2 :=
  Fast.Band.valid (r:=7) (k:=42) (s:=2) (by decide +kernel)
theorem rows239 : Fast.Chunk cfg 239 7 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree073
