import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows807 : Fast.Chunk cfg 807 2 :=
  Fast.Band.valid (r:=10) (k:=18) (s:=1) (by decide +kernel)
theorem rows809 : Fast.Chunk cfg 809 2 :=
  Fast.Band.valid (r:=10) (k:=20) (s:=1) (by decide +kernel)
theorem rows811 : Fast.Chunk cfg 811 2 :=
  Fast.Band.valid (r:=10) (k:=22) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
