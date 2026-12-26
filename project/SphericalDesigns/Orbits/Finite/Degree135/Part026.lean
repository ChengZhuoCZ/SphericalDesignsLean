import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows155 : Fast.Chunk cfg 155 2 :=
  Fast.Band.valid (r:=2) (k:=48) (s:=2) (by decide +kernel)
theorem rows157 : Fast.Chunk cfg 157 2 :=
  Fast.Band.valid (r:=2) (k:=52) (s:=2) (by decide +kernel)
theorem rows159 : Fast.Chunk cfg 159 2 :=
  Fast.Band.valid (r:=2) (k:=56) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
