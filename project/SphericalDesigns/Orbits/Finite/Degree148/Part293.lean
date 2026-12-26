import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows879 : Fast.Chunk cfg 879 1 :=
  Fast.Band.valid (r:=7) (k:=47) (s:=1) (by decide +kernel)
theorem rows880 : Fast.Chunk cfg 880 1 :=
  Fast.Band.valid (r:=7) (k:=48) (s:=1) (by decide +kernel)
theorem rows881 : Fast.Chunk cfg 881 1 :=
  Fast.Band.valid (r:=7) (k:=49) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
