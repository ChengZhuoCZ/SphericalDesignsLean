import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows795 : Fast.Chunk cfg 795 2 :=
  Fast.Band.valid (r:=10) (k:=6) (s:=1) (by decide +kernel)
theorem rows797 : Fast.Chunk cfg 797 2 :=
  Fast.Band.valid (r:=10) (k:=8) (s:=1) (by decide +kernel)
theorem rows799 : Fast.Chunk cfg 799 2 :=
  Fast.Band.valid (r:=10) (k:=10) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
