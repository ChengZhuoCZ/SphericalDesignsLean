import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows204 : Fast.Chunk cfg 204 3 :=
  Fast.Band.valid (r:=4) (k:=42) (s:=2) (by decide +kernel)
theorem rows207 : Fast.Chunk cfg 207 3 :=
  Fast.Band.valid (r:=4) (k:=48) (s:=2) (by decide +kernel)
theorem rows210 : Fast.Chunk cfg 210 3 :=
  Fast.Band.valid (r:=4) (k:=54) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
