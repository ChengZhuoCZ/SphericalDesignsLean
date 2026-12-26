import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows97 : Fast.Chunk cfg 97 3 :=
  Fast.Band.valid (r:=1) (k:=3) (s:=1) (by decide +kernel)
theorem rows100 : Fast.Chunk cfg 100 3 :=
  Fast.Band.valid (r:=1) (k:=6) (s:=1) (by decide +kernel)
theorem rows103 : Fast.Chunk cfg 103 3 :=
  Fast.Band.valid (r:=1) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094
