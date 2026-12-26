import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows205 : Fast.Chunk cfg 205 3 :=
  Fast.Band.valid (r:=2) (k:=24) (s:=1) (by decide +kernel)
theorem rows208 : Fast.Chunk cfg 208 3 :=
  Fast.Band.valid (r:=2) (k:=27) (s:=1) (by decide +kernel)
theorem rows211 : Fast.Chunk cfg 211 3 :=
  Fast.Band.valid (r:=2) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094
