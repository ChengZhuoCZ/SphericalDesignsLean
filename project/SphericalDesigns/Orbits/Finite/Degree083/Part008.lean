import SphericalDesigns.Orbits.Finite.Degree083.Inputs

namespace SphericalDesigns.Orbits.Degree083
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows209 : Fast.Chunk cfg 209 10 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=2) (by decide +kernel)
theorem rows219 : Fast.Chunk cfg 219 4 :=
  Fast.Band.valid (r:=7) (k:=20) (s:=2) (by decide +kernel)
theorem rows223 : Fast.Chunk cfg 223 10 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree083
