import SphericalDesigns.Orbits.Finite.Degree078.Inputs

namespace SphericalDesigns.Orbits.Degree078
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows21 : Fast.Chunk cfg 21 7 :=
  Fast.Band.valid (r:=0) (k:=22) (s:=1) (by decide +kernel)
theorem rows28 : Fast.Chunk cfg 28 7 :=
  Fast.Band.valid (r:=0) (k:=29) (s:=1) (by decide +kernel)
theorem rows35 : Fast.Chunk cfg 35 7 :=
  Fast.Band.valid (r:=0) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree078
