import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows249 : Fast.Chunk cfg 249 2 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=2) (by decide +kernel)
theorem rows251 : Fast.Chunk cfg 251 2 :=
  Fast.Band.valid (r:=4) (k:=4) (s:=2) (by decide +kernel)
theorem rows253 : Fast.Chunk cfg 253 2 :=
  Fast.Band.valid (r:=4) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139
