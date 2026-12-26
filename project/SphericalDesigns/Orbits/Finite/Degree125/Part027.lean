import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows162 : Fast.Chunk cfg 162 2 :=
  Fast.Band.valid (r:=2) (k:=80) (s:=2) (by decide +kernel)
theorem rows164 : Fast.Chunk cfg 164 2 :=
  Fast.Band.valid (r:=2) (k:=84) (s:=2) (by decide +kernel)
theorem rows166 : Fast.Chunk cfg 166 2 :=
  Fast.Band.valid (r:=2) (k:=88) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
