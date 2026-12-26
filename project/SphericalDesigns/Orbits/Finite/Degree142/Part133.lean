import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows399 : Fast.Chunk cfg 399 1 :=
  Fast.Band.valid (r:=2) (k:=122) (s:=1) (by decide +kernel)
theorem rows400 : Fast.Chunk cfg 400 1 :=
  Fast.Band.valid (r:=2) (k:=123) (s:=1) (by decide +kernel)
theorem rows401 : Fast.Chunk cfg 401 1 :=
  Fast.Band.valid (r:=2) (k:=124) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
