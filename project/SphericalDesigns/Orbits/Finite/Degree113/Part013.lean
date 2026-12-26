import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows116 : Fast.Chunk cfg 116 3 :=
  Fast.Band.valid (r:=2) (k:=12) (s:=2) (by decide +kernel)
theorem rows119 : Fast.Chunk cfg 119 3 :=
  Fast.Band.valid (r:=2) (k:=18) (s:=2) (by decide +kernel)
theorem rows122 : Fast.Chunk cfg 122 3 :=
  Fast.Band.valid (r:=2) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
