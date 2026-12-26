import SphericalDesigns.Orbits.Finite.Degree078.Inputs

namespace SphericalDesigns.Orbits.Degree078
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows241 : Fast.Chunk cfg 241 7 :=
  Fast.Band.valid (r:=3) (k:=35) (s:=1) (by decide +kernel)
theorem rows248 : Fast.Chunk cfg 248 7 :=
  Fast.Band.valid (r:=3) (k:=42) (s:=1) (by decide +kernel)
theorem rows255 : Fast.Chunk cfg 255 7 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree078
