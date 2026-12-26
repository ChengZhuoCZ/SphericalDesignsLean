import SphericalDesigns.Orbits.Finite.Degree078.Inputs

namespace SphericalDesigns.Orbits.Degree078
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows120 : Fast.Chunk cfg 120 7 :=
  Fast.Band.valid (r:=1) (k:=42) (s:=1) (by decide +kernel)
theorem rows127 : Fast.Chunk cfg 127 7 :=
  Fast.Band.valid (r:=1) (k:=49) (s:=1) (by decide +kernel)
theorem rows134 : Fast.Chunk cfg 134 7 :=
  Fast.Band.valid (r:=1) (k:=56) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree078
