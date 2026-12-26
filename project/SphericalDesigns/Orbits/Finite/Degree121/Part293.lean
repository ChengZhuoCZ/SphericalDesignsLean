import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows879 : Fast.Chunk cfg 879 1 :=
  Fast.Band.valid (r:=22) (k:=0) (s:=2) (by decide +kernel)
theorem rows880 : Fast.Chunk cfg 880 1 :=
  Fast.Band.valid (r:=22) (k:=2) (s:=2) (by decide +kernel)
theorem rows881 : Fast.Chunk cfg 881 1 :=
  Fast.Band.valid (r:=22) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
