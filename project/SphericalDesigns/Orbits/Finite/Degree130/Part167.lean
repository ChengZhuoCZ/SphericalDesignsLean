import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows501 : Fast.Chunk cfg 501 1 :=
  Fast.Band.valid (r:=4) (k:=38) (s:=1) (by decide +kernel)
theorem rows502 : Fast.Chunk cfg 502 1 :=
  Fast.Band.valid (r:=4) (k:=39) (s:=1) (by decide +kernel)
theorem rows503 : Fast.Chunk cfg 503 1 :=
  Fast.Band.valid (r:=4) (k:=40) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
