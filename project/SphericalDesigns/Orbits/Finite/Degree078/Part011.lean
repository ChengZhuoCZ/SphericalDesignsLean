import SphericalDesigns.Orbits.Finite.Degree078.Inputs

namespace SphericalDesigns.Orbits.Degree078
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows220 : Fast.Chunk cfg 220 7 :=
  Fast.Band.valid (r:=3) (k:=14) (s:=1) (by decide +kernel)
theorem rows227 : Fast.Chunk cfg 227 7 :=
  Fast.Band.valid (r:=3) (k:=21) (s:=1) (by decide +kernel)
theorem rows234 : Fast.Chunk cfg 234 7 :=
  Fast.Band.valid (r:=3) (k:=28) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree078
