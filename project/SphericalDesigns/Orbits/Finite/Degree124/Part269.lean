import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows807 : Fast.Chunk cfg 807 1 :=
  Fast.Band.valid (r:=8) (k:=32) (s:=1) (by decide +kernel)
theorem rows808 : Fast.Chunk cfg 808 1 :=
  Fast.Band.valid (r:=8) (k:=33) (s:=1) (by decide +kernel)
theorem rows809 : Fast.Chunk cfg 809 1 :=
  Fast.Band.valid (r:=8) (k:=34) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
