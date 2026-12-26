import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows807 : Fast.Chunk cfg 807 1 :=
  Fast.Band.valid (r:=6) (k:=46) (s:=1) (by decide +kernel)
theorem rows808 : Fast.Chunk cfg 808 1 :=
  Fast.Band.valid (r:=6) (k:=47) (s:=1) (by decide +kernel)
theorem rows809 : Fast.Chunk cfg 809 1 :=
  Fast.Band.valid (r:=6) (k:=48) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
