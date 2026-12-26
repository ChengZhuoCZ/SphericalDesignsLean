import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows162 : Fast.Chunk cfg 162 2 :=
  Fast.Band.valid (r:=2) (k:=36) (s:=2) (by decide +kernel)
theorem rows164 : Fast.Chunk cfg 164 2 :=
  Fast.Band.valid (r:=2) (k:=40) (s:=2) (by decide +kernel)
theorem rows166 : Fast.Chunk cfg 166 2 :=
  Fast.Band.valid (r:=2) (k:=44) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
