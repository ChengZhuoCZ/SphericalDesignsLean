import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows840 : Fast.Chunk cfg 840 1 :=
  Fast.Band.valid (r:=6) (k:=79) (s:=1) (by decide +kernel)
theorem rows841 : Fast.Chunk cfg 841 1 :=
  Fast.Band.valid (r:=6) (k:=80) (s:=1) (by decide +kernel)
theorem rows842 : Fast.Chunk cfg 842 1 :=
  Fast.Band.valid (r:=6) (k:=81) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
