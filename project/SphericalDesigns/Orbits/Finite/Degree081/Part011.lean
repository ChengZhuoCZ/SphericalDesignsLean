import SphericalDesigns.Orbits.Finite.Degree081.Inputs

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows161 : Fast.Chunk cfg 161 5 :=
  Fast.Band.valid (r:=4) (k:=20) (s:=2) (by decide +kernel)
theorem rows166 : Fast.Chunk cfg 166 5 :=
  Fast.Band.valid (r:=4) (k:=30) (s:=2) (by decide +kernel)
theorem rows171 : Fast.Chunk cfg 171 5 :=
  Fast.Band.valid (r:=4) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree081
