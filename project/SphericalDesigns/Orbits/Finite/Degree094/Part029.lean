import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows259 : Fast.Chunk cfg 259 1 :=
  Fast.Band.valid (r:=2) (k:=78) (s:=1) (by decide +kernel)
theorem rows260 : Fast.Chunk cfg 260 3 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=1) (by decide +kernel)
theorem rows263 : Fast.Chunk cfg 263 3 :=
  Fast.Band.valid (r:=3) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094
