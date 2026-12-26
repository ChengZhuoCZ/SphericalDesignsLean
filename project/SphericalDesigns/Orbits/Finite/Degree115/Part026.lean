import SphericalDesigns.Orbits.Finite.Degree115.Inputs

namespace SphericalDesigns.Orbits.Degree115
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows299 : Fast.Chunk cfg 299 4 :=
  Fast.Band.valid (r:=6) (k:=24) (s:=2) (by decide +kernel)
theorem rows303 : Fast.Chunk cfg 303 4 :=
  Fast.Band.valid (r:=6) (k:=32) (s:=2) (by decide +kernel)
theorem rows307 : Fast.Chunk cfg 307 4 :=
  Fast.Band.valid (r:=6) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree115
