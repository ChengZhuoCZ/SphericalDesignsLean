import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows501 : Fast.Chunk cfg 501 2 :=
  Fast.Band.valid (r:=4) (k:=78) (s:=1) (by decide +kernel)
theorem rows503 : Fast.Chunk cfg 503 1 :=
  Fast.Band.valid (r:=4) (k:=80) (s:=1) (by decide +kernel)
theorem rows504 : Fast.Chunk cfg 504 2 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
