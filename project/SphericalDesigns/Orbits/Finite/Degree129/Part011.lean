import SphericalDesigns.Orbits.Finite.Degree129.Inputs

namespace SphericalDesigns.Orbits.Degree129
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows97 : Fast.Chunk cfg 97 3 :=
  Fast.Band.valid (r:=1) (k:=66) (s:=2) (by decide +kernel)
theorem rows100 : Fast.Chunk cfg 100 3 :=
  Fast.Band.valid (r:=1) (k:=72) (s:=2) (by decide +kernel)
theorem rows103 : Fast.Chunk cfg 103 3 :=
  Fast.Band.valid (r:=1) (k:=78) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree129
