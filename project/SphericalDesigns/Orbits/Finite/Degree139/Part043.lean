import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows255 : Fast.Chunk cfg 255 2 :=
  Fast.Band.valid (r:=4) (k:=12) (s:=2) (by decide +kernel)
theorem rows257 : Fast.Chunk cfg 257 2 :=
  Fast.Band.valid (r:=4) (k:=16) (s:=2) (by decide +kernel)
theorem rows259 : Fast.Chunk cfg 259 2 :=
  Fast.Band.valid (r:=4) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139
