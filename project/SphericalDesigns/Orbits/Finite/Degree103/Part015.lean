import SphericalDesigns.Orbits.Finite.Degree103.Inputs

namespace SphericalDesigns.Orbits.Degree103
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows218 : Fast.Chunk cfg 218 1 :=
  Fast.Band.valid (r:=4) (k:=70) (s:=2) (by decide +kernel)
theorem rows219 : Fast.Chunk cfg 219 5 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=2) (by decide +kernel)
theorem rows224 : Fast.Chunk cfg 224 5 :=
  Fast.Band.valid (r:=5) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree103
