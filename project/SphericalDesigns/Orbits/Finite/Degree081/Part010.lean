import SphericalDesigns.Orbits.Finite.Degree081.Inputs

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows146 : Fast.Chunk cfg 146 5 :=
  Fast.Band.valid (r:=3) (k:=60) (s:=2) (by decide +kernel)
theorem rows151 : Fast.Chunk cfg 151 5 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=2) (by decide +kernel)
theorem rows156 : Fast.Chunk cfg 156 5 :=
  Fast.Band.valid (r:=4) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree081
