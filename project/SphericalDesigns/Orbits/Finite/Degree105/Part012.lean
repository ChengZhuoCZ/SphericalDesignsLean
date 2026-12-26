import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows72 : Fast.Chunk cfg 72 2 :=
  Fast.Band.valid (r:=1) (k:=40) (s:=2) (by decide +kernel)
theorem rows74 : Fast.Chunk cfg 74 2 :=
  Fast.Band.valid (r:=1) (k:=44) (s:=2) (by decide +kernel)
theorem rows76 : Fast.Chunk cfg 76 2 :=
  Fast.Band.valid (r:=1) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
