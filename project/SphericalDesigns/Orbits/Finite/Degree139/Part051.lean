import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows303 : Fast.Chunk cfg 303 2 :=
  Fast.Band.valid (r:=5) (k:=8) (s:=2) (by decide +kernel)
theorem rows305 : Fast.Chunk cfg 305 2 :=
  Fast.Band.valid (r:=5) (k:=12) (s:=2) (by decide +kernel)
theorem rows307 : Fast.Chunk cfg 307 2 :=
  Fast.Band.valid (r:=5) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139
