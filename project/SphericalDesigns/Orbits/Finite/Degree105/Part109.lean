import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows638 : Fast.Chunk cfg 638 2 :=
  Fast.Band.valid (r:=17) (k:=20) (s:=2) (by decide +kernel)
theorem rows640 : Fast.Chunk cfg 640 2 :=
  Fast.Band.valid (r:=17) (k:=24) (s:=2) (by decide +kernel)
theorem rows642 : Fast.Chunk cfg 642 2 :=
  Fast.Band.valid (r:=17) (k:=28) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
