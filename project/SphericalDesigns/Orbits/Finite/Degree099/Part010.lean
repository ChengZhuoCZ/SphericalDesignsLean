import SphericalDesigns.Orbits.Finite.Degree099.Inputs

namespace SphericalDesigns.Orbits.Degree099
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows199 : Fast.Chunk cfg 199 7 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=2) (by decide +kernel)
theorem rows206 : Fast.Chunk cfg 206 7 :=
  Fast.Band.valid (r:=5) (k:=14) (s:=2) (by decide +kernel)
theorem rows213 : Fast.Chunk cfg 213 7 :=
  Fast.Band.valid (r:=5) (k:=28) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree099
