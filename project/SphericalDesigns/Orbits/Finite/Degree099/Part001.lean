import SphericalDesigns.Orbits.Finite.Degree099.Inputs

namespace SphericalDesigns.Orbits.Degree099
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows21 : Fast.Chunk cfg 21 7 :=
  Fast.Band.valid (r:=0) (k:=44) (s:=2) (by decide +kernel)
theorem rows28 : Fast.Chunk cfg 28 7 :=
  Fast.Band.valid (r:=0) (k:=58) (s:=2) (by decide +kernel)
theorem rows35 : Fast.Chunk cfg 35 7 :=
  Fast.Band.valid (r:=0) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree099
