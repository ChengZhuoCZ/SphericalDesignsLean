import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows36 : Fast.Chunk cfg 36 1 :=
  Fast.Band.valid (r:=0) (k:=37) (s:=1) (by decide +kernel)
theorem rows37 : Fast.Chunk cfg 37 1 :=
  Fast.Band.valid (r:=0) (k:=38) (s:=1) (by decide +kernel)
theorem rows38 : Fast.Chunk cfg 38 1 :=
  Fast.Band.valid (r:=0) (k:=39) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140
