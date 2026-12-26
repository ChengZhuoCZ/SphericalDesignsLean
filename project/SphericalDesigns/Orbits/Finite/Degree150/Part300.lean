import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows900 : Fast.Chunk cfg 900 1 :=
  Fast.Band.valid (r:=7) (k:=54) (s:=1) (by decide +kernel)
theorem rows901 : Fast.Chunk cfg 901 1 :=
  Fast.Band.valid (r:=7) (k:=55) (s:=1) (by decide +kernel)
theorem rows902 : Fast.Chunk cfg 902 1 :=
  Fast.Band.valid (r:=7) (k:=56) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
