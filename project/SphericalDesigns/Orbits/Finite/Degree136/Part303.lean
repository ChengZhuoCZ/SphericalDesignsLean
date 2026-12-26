import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows909 : Fast.Chunk cfg 909 1 :=
  Fast.Band.valid (r:=8) (k:=38) (s:=1) (by decide +kernel)
theorem rows910 : Fast.Chunk cfg 910 1 :=
  Fast.Band.valid (r:=8) (k:=39) (s:=1) (by decide +kernel)
theorem rows911 : Fast.Chunk cfg 911 1 :=
  Fast.Band.valid (r:=8) (k:=40) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
