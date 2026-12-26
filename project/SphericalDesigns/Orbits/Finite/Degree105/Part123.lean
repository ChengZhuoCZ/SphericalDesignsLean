import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows716 : Fast.Chunk cfg 716 2 :=
  Fast.Band.valid (r:=23) (k:=8) (s:=2) (by decide +kernel)
theorem rows718 : Fast.Chunk cfg 718 1 :=
  Fast.Band.valid (r:=23) (k:=12) (s:=2) (by decide +kernel)
theorem rows719 : Fast.Chunk cfg 719 2 :=
  Fast.Band.valid (r:=24) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
