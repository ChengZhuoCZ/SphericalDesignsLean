import SphericalDesigns.Orbits.Finite.Degree108.Inputs

namespace SphericalDesigns.Orbits.Degree108
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows36 : Fast.Chunk cfg 36 2 :=
  Fast.Band.valid (r:=0) (k:=37) (s:=1) (by decide +kernel)
theorem rows38 : Fast.Chunk cfg 38 2 :=
  Fast.Band.valid (r:=0) (k:=39) (s:=1) (by decide +kernel)
theorem rows40 : Fast.Chunk cfg 40 2 :=
  Fast.Band.valid (r:=0) (k:=41) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree108
