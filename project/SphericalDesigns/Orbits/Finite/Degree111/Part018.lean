import SphericalDesigns.Orbits.Finite.Degree111.Inputs

namespace SphericalDesigns.Orbits.Degree111
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows215 : Fast.Chunk cfg 215 4 :=
  Fast.Band.valid (r:=4) (k:=32) (s:=2) (by decide +kernel)
theorem rows219 : Fast.Chunk cfg 219 4 :=
  Fast.Band.valid (r:=4) (k:=40) (s:=2) (by decide +kernel)
theorem rows223 : Fast.Chunk cfg 223 4 :=
  Fast.Band.valid (r:=4) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree111
