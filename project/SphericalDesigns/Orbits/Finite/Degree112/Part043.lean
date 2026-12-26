import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows257 : Fast.Chunk cfg 257 2 :=
  Fast.Band.valid (r:=2) (k:=40) (s:=1) (by decide +kernel)
theorem rows259 : Fast.Chunk cfg 259 2 :=
  Fast.Band.valid (r:=2) (k:=42) (s:=1) (by decide +kernel)
theorem rows261 : Fast.Chunk cfg 261 2 :=
  Fast.Band.valid (r:=2) (k:=44) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112
