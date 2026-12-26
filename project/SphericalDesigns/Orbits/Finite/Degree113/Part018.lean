import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows161 : Fast.Chunk cfg 161 3 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=2) (by decide +kernel)
theorem rows164 : Fast.Chunk cfg 164 3 :=
  Fast.Band.valid (r:=3) (k:=6) (s:=2) (by decide +kernel)
theorem rows167 : Fast.Chunk cfg 167 3 :=
  Fast.Band.valid (r:=3) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
