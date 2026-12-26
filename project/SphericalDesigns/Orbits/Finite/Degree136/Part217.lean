import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows651 : Fast.Chunk cfg 651 1 :=
  Fast.Band.valid (r:=5) (k:=47) (s:=1) (by decide +kernel)
theorem rows652 : Fast.Chunk cfg 652 1 :=
  Fast.Band.valid (r:=5) (k:=48) (s:=1) (by decide +kernel)
theorem rows653 : Fast.Chunk cfg 653 1 :=
  Fast.Band.valid (r:=5) (k:=49) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
