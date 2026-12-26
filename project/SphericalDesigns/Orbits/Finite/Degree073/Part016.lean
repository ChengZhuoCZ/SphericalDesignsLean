import SphericalDesigns.Orbits.Finite.Degree073.Inputs

namespace SphericalDesigns.Orbits.Degree073
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows303 : Fast.Chunk cfg 303 7 :=
  Fast.Band.valid (r:=11) (k:=14) (s:=2) (by decide +kernel)
theorem rows310 : Fast.Chunk cfg 310 1 :=
  Fast.Band.valid (r:=11) (k:=28) (s:=2) (by decide +kernel)
theorem rows311 : Fast.Chunk cfg 311 7 :=
  Fast.Band.valid (r:=12) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree073
