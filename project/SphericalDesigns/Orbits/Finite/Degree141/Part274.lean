import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows822 : Fast.Chunk cfg 822 1 :=
  Fast.Band.valid (r:=14) (k:=22) (s:=2) (by decide +kernel)
theorem rows823 : Fast.Chunk cfg 823 1 :=
  Fast.Band.valid (r:=14) (k:=24) (s:=2) (by decide +kernel)
theorem rows824 : Fast.Chunk cfg 824 1 :=
  Fast.Band.valid (r:=14) (k:=26) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
