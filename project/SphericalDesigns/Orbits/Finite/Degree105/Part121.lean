import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows705 : Fast.Chunk cfg 705 2 :=
  Fast.Band.valid (r:=22) (k:=4) (s:=2) (by decide +kernel)
theorem rows707 : Fast.Chunk cfg 707 2 :=
  Fast.Band.valid (r:=22) (k:=8) (s:=2) (by decide +kernel)
theorem rows709 : Fast.Chunk cfg 709 2 :=
  Fast.Band.valid (r:=22) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
