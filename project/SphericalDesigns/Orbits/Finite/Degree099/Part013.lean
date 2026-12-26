import SphericalDesigns.Orbits.Finite.Degree099.Inputs

namespace SphericalDesigns.Orbits.Degree099
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows258 : Fast.Chunk cfg 258 1 :=
  Fast.Band.valid (r:=7) (k:=28) (s:=2) (by decide +kernel)
theorem rows259 : Fast.Chunk cfg 259 7 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=2) (by decide +kernel)
theorem rows266 : Fast.Chunk cfg 266 3 :=
  Fast.Band.valid (r:=8) (k:=14) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree099
