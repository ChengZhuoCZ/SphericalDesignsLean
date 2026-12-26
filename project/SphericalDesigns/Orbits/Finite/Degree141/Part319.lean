import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows957 : Fast.Chunk cfg 957 1 :=
  Fast.Band.valid (r:=17) (k:=46) (s:=2) (by decide +kernel)
theorem rows958 : Fast.Chunk cfg 958 1 :=
  Fast.Band.valid (r:=17) (k:=48) (s:=2) (by decide +kernel)
theorem rows959 : Fast.Chunk cfg 959 1 :=
  Fast.Band.valid (r:=17) (k:=50) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
