import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows297 : Fast.Chunk cfg 297 2 :=
  Fast.Band.valid (r:=4) (k:=96) (s:=2) (by decide +kernel)
theorem rows299 : Fast.Chunk cfg 299 2 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=2) (by decide +kernel)
theorem rows301 : Fast.Chunk cfg 301 2 :=
  Fast.Band.valid (r:=5) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139
