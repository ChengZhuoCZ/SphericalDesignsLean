import SphericalDesigns.Orbits.Finite.Degree078.Inputs

namespace SphericalDesigns.Orbits.Degree078
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows99 : Fast.Chunk cfg 99 7 :=
  Fast.Band.valid (r:=1) (k:=21) (s:=1) (by decide +kernel)
theorem rows106 : Fast.Chunk cfg 106 7 :=
  Fast.Band.valid (r:=1) (k:=28) (s:=1) (by decide +kernel)
theorem rows113 : Fast.Chunk cfg 113 7 :=
  Fast.Band.valid (r:=1) (k:=35) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree078
