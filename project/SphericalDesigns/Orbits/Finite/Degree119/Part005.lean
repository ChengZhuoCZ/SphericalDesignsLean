import SphericalDesigns.Orbits.Finite.Degree119.Inputs

namespace SphericalDesigns.Orbits.Degree119
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows59 : Fast.Chunk cfg 59 4 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=2) (by decide +kernel)
theorem rows63 : Fast.Chunk cfg 63 4 :=
  Fast.Band.valid (r:=1) (k:=8) (s:=2) (by decide +kernel)
theorem rows67 : Fast.Chunk cfg 67 4 :=
  Fast.Band.valid (r:=1) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree119
