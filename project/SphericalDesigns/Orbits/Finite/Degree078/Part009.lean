import SphericalDesigns.Orbits.Finite.Degree078.Inputs

namespace SphericalDesigns.Orbits.Degree078
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows182 : Fast.Chunk cfg 182 7 :=
  Fast.Band.valid (r:=2) (k:=35) (s:=1) (by decide +kernel)
theorem rows189 : Fast.Chunk cfg 189 7 :=
  Fast.Band.valid (r:=2) (k:=42) (s:=1) (by decide +kernel)
theorem rows196 : Fast.Chunk cfg 196 7 :=
  Fast.Band.valid (r:=2) (k:=49) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree078
