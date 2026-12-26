import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows170 : Fast.Chunk cfg 170 3 :=
  Fast.Band.valid (r:=1) (k:=78) (s:=1) (by decide +kernel)
theorem rows173 : Fast.Chunk cfg 173 3 :=
  Fast.Band.valid (r:=1) (k:=81) (s:=1) (by decide +kernel)
theorem rows176 : Fast.Chunk cfg 176 1 :=
  Fast.Band.valid (r:=1) (k:=84) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
