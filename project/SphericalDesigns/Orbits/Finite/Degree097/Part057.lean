import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows501 : Fast.Chunk cfg 501 2 :=
  Fast.Band.valid (r:=13) (k:=42) (s:=2) (by decide +kernel)
theorem rows503 : Fast.Chunk cfg 503 3 :=
  Fast.Band.valid (r:=14) (k:=0) (s:=2) (by decide +kernel)
theorem rows506 : Fast.Chunk cfg 506 3 :=
  Fast.Band.valid (r:=14) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
