import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows160 : Fast.Chunk cfg 160 3 :=
  Fast.Band.valid (r:=1) (k:=60) (s:=1) (by decide +kernel)
theorem rows163 : Fast.Chunk cfg 163 3 :=
  Fast.Band.valid (r:=1) (k:=63) (s:=1) (by decide +kernel)
theorem rows166 : Fast.Chunk cfg 166 3 :=
  Fast.Band.valid (r:=1) (k:=66) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100
