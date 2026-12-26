import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows900 : Fast.Chunk cfg 900 1 :=
  Fast.Band.valid (r:=11) (k:=10) (s:=1) (by decide +kernel)
theorem rows901 : Fast.Chunk cfg 901 1 :=
  Fast.Band.valid (r:=11) (k:=11) (s:=1) (by decide +kernel)
theorem rows902 : Fast.Chunk cfg 902 1 :=
  Fast.Band.valid (r:=11) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
