import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows161 : Fast.Chunk cfg 161 3 :=
  Fast.Band.valid (r:=1) (k:=69) (s:=1) (by decide +kernel)
theorem rows164 : Fast.Chunk cfg 164 3 :=
  Fast.Band.valid (r:=1) (k:=72) (s:=1) (by decide +kernel)
theorem rows167 : Fast.Chunk cfg 167 3 :=
  Fast.Band.valid (r:=1) (k:=75) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
