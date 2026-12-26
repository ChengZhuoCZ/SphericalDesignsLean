import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1305 : Fast.Chunk cfg 1305 1 :=
  Fast.Band.valid (r:=29) (k:=2) (s:=2) (by decide +kernel)
theorem rows1306 : Fast.Chunk cfg 1306 1 :=
  Fast.Band.valid (r:=29) (k:=4) (s:=2) (by decide +kernel)
theorem rows1307 : Fast.Chunk cfg 1307 1 :=
  Fast.Band.valid (r:=29) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
