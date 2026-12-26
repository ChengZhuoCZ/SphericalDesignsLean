import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows909 : Fast.Chunk cfg 909 1 :=
  Fast.Band.valid (r:=7) (k:=49) (s:=1) (by decide +kernel)
theorem rows910 : Fast.Chunk cfg 910 1 :=
  Fast.Band.valid (r:=7) (k:=50) (s:=1) (by decide +kernel)
theorem rows911 : Fast.Chunk cfg 911 1 :=
  Fast.Band.valid (r:=7) (k:=51) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
