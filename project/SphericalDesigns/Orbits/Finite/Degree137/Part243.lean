import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows729 : Fast.Chunk cfg 729 1 :=
  Fast.Band.valid (r:=15) (k:=20) (s:=2) (by decide +kernel)
theorem rows730 : Fast.Chunk cfg 730 1 :=
  Fast.Band.valid (r:=15) (k:=22) (s:=2) (by decide +kernel)
theorem rows731 : Fast.Chunk cfg 731 1 :=
  Fast.Band.valid (r:=15) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
