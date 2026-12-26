import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows705 : Fast.Chunk cfg 705 2 :=
  Fast.Band.valid (r:=10) (k:=16) (s:=1) (by decide +kernel)
theorem rows707 : Fast.Chunk cfg 707 2 :=
  Fast.Band.valid (r:=10) (k:=18) (s:=1) (by decide +kernel)
theorem rows709 : Fast.Chunk cfg 709 2 :=
  Fast.Band.valid (r:=10) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104
