import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows204 : Fast.Chunk cfg 204 1 :=
  Fast.Band.valid (r:=1) (k:=68) (s:=1) (by decide +kernel)
theorem rows205 : Fast.Chunk cfg 205 1 :=
  Fast.Band.valid (r:=1) (k:=69) (s:=1) (by decide +kernel)
theorem rows206 : Fast.Chunk cfg 206 1 :=
  Fast.Band.valid (r:=1) (k:=70) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
