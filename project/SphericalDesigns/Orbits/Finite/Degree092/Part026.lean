import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows231 : Fast.Chunk cfg 231 3 :=
  Fast.Band.valid (r:=2) (k:=54) (s:=1) (by decide +kernel)
theorem rows234 : Fast.Chunk cfg 234 3 :=
  Fast.Band.valid (r:=2) (k:=57) (s:=1) (by decide +kernel)
theorem rows237 : Fast.Chunk cfg 237 3 :=
  Fast.Band.valid (r:=2) (k:=60) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
