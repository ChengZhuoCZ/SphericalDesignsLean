import SphericalDesigns.Orbits.Finite.Degree099.Inputs

namespace SphericalDesigns.Orbits.Degree099
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows122 : Fast.Chunk cfg 122 7 :=
  Fast.Band.valid (r:=2) (k:=56) (s:=2) (by decide +kernel)
theorem rows129 : Fast.Chunk cfg 129 5 :=
  Fast.Band.valid (r:=2) (k:=70) (s:=2) (by decide +kernel)
theorem rows134 : Fast.Chunk cfg 134 7 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree099
