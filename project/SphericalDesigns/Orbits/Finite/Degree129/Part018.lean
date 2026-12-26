import SphericalDesigns.Orbits.Finite.Degree129.Inputs

namespace SphericalDesigns.Orbits.Degree129
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows160 : Fast.Chunk cfg 160 3 :=
  Fast.Band.valid (r:=2) (k:=72) (s:=2) (by decide +kernel)
theorem rows163 : Fast.Chunk cfg 163 3 :=
  Fast.Band.valid (r:=2) (k:=78) (s:=2) (by decide +kernel)
theorem rows166 : Fast.Chunk cfg 166 3 :=
  Fast.Band.valid (r:=2) (k:=84) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree129
