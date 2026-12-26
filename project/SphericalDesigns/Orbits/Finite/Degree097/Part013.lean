import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows116 : Fast.Chunk cfg 116 3 :=
  Fast.Band.valid (r:=2) (k:=42) (s:=2) (by decide +kernel)
theorem rows119 : Fast.Chunk cfg 119 3 :=
  Fast.Band.valid (r:=2) (k:=48) (s:=2) (by decide +kernel)
theorem rows122 : Fast.Chunk cfg 122 3 :=
  Fast.Band.valid (r:=2) (k:=54) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
