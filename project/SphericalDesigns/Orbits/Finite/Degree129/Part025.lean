import SphericalDesigns.Orbits.Finite.Degree129.Inputs

namespace SphericalDesigns.Orbits.Degree129
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows221 : Fast.Chunk cfg 221 3 :=
  Fast.Band.valid (r:=3) (k:=84) (s:=2) (by decide +kernel)
theorem rows224 : Fast.Chunk cfg 224 3 :=
  Fast.Band.valid (r:=3) (k:=90) (s:=2) (by decide +kernel)
theorem rows227 : Fast.Chunk cfg 227 2 :=
  Fast.Band.valid (r:=3) (k:=96) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree129
