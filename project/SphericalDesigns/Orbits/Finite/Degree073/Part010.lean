import SphericalDesigns.Orbits.Finite.Degree073.Inputs

namespace SphericalDesigns.Orbits.Degree073
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows191 : Fast.Chunk cfg 191 7 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=2) (by decide +kernel)
theorem rows198 : Fast.Chunk cfg 198 7 :=
  Fast.Band.valid (r:=6) (k:=14) (s:=2) (by decide +kernel)
theorem rows205 : Fast.Chunk cfg 205 7 :=
  Fast.Band.valid (r:=6) (k:=28) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree073
