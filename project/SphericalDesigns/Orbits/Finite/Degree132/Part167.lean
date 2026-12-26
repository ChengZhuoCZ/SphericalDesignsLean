import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows501 : Fast.Chunk cfg 501 1 :=
  Fast.Band.valid (r:=4) (k:=18) (s:=1) (by decide +kernel)
theorem rows502 : Fast.Chunk cfg 502 1 :=
  Fast.Band.valid (r:=4) (k:=19) (s:=1) (by decide +kernel)
theorem rows503 : Fast.Chunk cfg 503 1 :=
  Fast.Band.valid (r:=4) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
