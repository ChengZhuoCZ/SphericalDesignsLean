import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows500 : Fast.Chunk cfg 500 2 :=
  Fast.Band.valid (r:=9) (k:=12) (s:=2) (by decide +kernel)
theorem rows502 : Fast.Chunk cfg 502 2 :=
  Fast.Band.valid (r:=9) (k:=16) (s:=2) (by decide +kernel)
theorem rows504 : Fast.Chunk cfg 504 2 :=
  Fast.Band.valid (r:=9) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
