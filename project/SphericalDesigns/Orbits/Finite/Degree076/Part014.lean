import SphericalDesigns.Orbits.Finite.Degree076.Inputs

namespace SphericalDesigns.Orbits.Degree076
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows242 : Fast.Chunk cfg 242 6 :=
  Fast.Band.valid (r:=3) (k:=36) (s:=1) (by decide +kernel)
theorem rows248 : Fast.Chunk cfg 248 6 :=
  Fast.Band.valid (r:=3) (k:=42) (s:=1) (by decide +kernel)
theorem rows254 : Fast.Chunk cfg 254 5 :=
  Fast.Band.valid (r:=3) (k:=48) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree076
