import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows909 : Fast.Chunk cfg 909 1 :=
  Fast.Band.valid (r:=11) (k:=19) (s:=1) (by decide +kernel)
theorem rows910 : Fast.Chunk cfg 910 1 :=
  Fast.Band.valid (r:=11) (k:=20) (s:=1) (by decide +kernel)
theorem rows911 : Fast.Chunk cfg 911 1 :=
  Fast.Band.valid (r:=12) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
