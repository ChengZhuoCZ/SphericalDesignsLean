import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows417 : Fast.Chunk cfg 417 1 :=
  Fast.Band.valid (r:=3) (k:=37) (s:=1) (by decide +kernel)
theorem rows418 : Fast.Chunk cfg 418 1 :=
  Fast.Band.valid (r:=3) (k:=38) (s:=1) (by decide +kernel)
theorem rows419 : Fast.Chunk cfg 419 1 :=
  Fast.Band.valid (r:=3) (k:=39) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
