import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows203 : Fast.Chunk cfg 203 2 :=
  Fast.Band.valid (r:=3) (k:=48) (s:=2) (by decide +kernel)
theorem rows205 : Fast.Chunk cfg 205 2 :=
  Fast.Band.valid (r:=3) (k:=52) (s:=2) (by decide +kernel)
theorem rows207 : Fast.Chunk cfg 207 2 :=
  Fast.Band.valid (r:=3) (k:=56) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
