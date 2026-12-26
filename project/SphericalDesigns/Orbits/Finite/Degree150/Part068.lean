import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows204 : Fast.Chunk cfg 204 1 :=
  Fast.Band.valid (r:=1) (k:=54) (s:=1) (by decide +kernel)
theorem rows205 : Fast.Chunk cfg 205 1 :=
  Fast.Band.valid (r:=1) (k:=55) (s:=1) (by decide +kernel)
theorem rows206 : Fast.Chunk cfg 206 1 :=
  Fast.Band.valid (r:=1) (k:=56) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
