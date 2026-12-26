import SphericalDesigns.Orbits.Finite.Degree078.Inputs

namespace SphericalDesigns.Orbits.Degree078
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows78 : Fast.Chunk cfg 78 7 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=1) (by decide +kernel)
theorem rows85 : Fast.Chunk cfg 85 7 :=
  Fast.Band.valid (r:=1) (k:=7) (s:=1) (by decide +kernel)
theorem rows92 : Fast.Chunk cfg 92 7 :=
  Fast.Band.valid (r:=1) (k:=14) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree078
