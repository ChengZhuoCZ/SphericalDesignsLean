import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows299 : Fast.Chunk cfg 299 2 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=2) (by decide +kernel)
theorem rows301 : Fast.Chunk cfg 301 2 :=
  Fast.Band.valid (r:=5) (k:=4) (s:=2) (by decide +kernel)
theorem rows303 : Fast.Chunk cfg 303 2 :=
  Fast.Band.valid (r:=5) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
