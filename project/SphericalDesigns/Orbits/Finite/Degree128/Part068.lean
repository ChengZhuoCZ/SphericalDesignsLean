import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows204 : Fast.Chunk cfg 204 1 :=
  Fast.Band.valid (r:=1) (k:=76) (s:=1) (by decide +kernel)
theorem rows205 : Fast.Chunk cfg 205 1 :=
  Fast.Band.valid (r:=1) (k:=77) (s:=1) (by decide +kernel)
theorem rows206 : Fast.Chunk cfg 206 1 :=
  Fast.Band.valid (r:=1) (k:=78) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
