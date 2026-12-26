import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows716 : Fast.Chunk cfg 716 2 :=
  Fast.Band.valid (r:=11) (k:=2) (s:=1) (by decide +kernel)
theorem rows718 : Fast.Chunk cfg 718 2 :=
  Fast.Band.valid (r:=11) (k:=4) (s:=1) (by decide +kernel)
theorem rows720 : Fast.Chunk cfg 720 2 :=
  Fast.Band.valid (r:=11) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104
