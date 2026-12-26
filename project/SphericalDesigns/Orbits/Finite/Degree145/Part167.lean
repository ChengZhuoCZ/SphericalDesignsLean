import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows501 : Fast.Chunk cfg 501 1 :=
  Fast.Band.valid (r:=7) (k:=66) (s:=2) (by decide +kernel)
theorem rows502 : Fast.Chunk cfg 502 1 :=
  Fast.Band.valid (r:=7) (k:=68) (s:=2) (by decide +kernel)
theorem rows503 : Fast.Chunk cfg 503 1 :=
  Fast.Band.valid (r:=7) (k:=70) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
