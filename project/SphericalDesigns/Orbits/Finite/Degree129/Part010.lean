import SphericalDesigns.Orbits.Finite.Degree129.Inputs

namespace SphericalDesigns.Orbits.Degree129
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows88 : Fast.Chunk cfg 88 3 :=
  Fast.Band.valid (r:=1) (k:=48) (s:=2) (by decide +kernel)
theorem rows91 : Fast.Chunk cfg 91 3 :=
  Fast.Band.valid (r:=1) (k:=54) (s:=2) (by decide +kernel)
theorem rows94 : Fast.Chunk cfg 94 3 :=
  Fast.Band.valid (r:=1) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree129
