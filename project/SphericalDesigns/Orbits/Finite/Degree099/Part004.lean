import SphericalDesigns.Orbits.Finite.Degree099.Inputs

namespace SphericalDesigns.Orbits.Degree099
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows84 : Fast.Chunk cfg 84 7 :=
  Fast.Band.valid (r:=1) (k:=70) (s:=2) (by decide +kernel)
theorem rows91 : Fast.Chunk cfg 91 3 :=
  Fast.Band.valid (r:=1) (k:=84) (s:=2) (by decide +kernel)
theorem rows94 : Fast.Chunk cfg 94 7 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree099
