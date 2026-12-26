import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows840 : Fast.Chunk cfg 840 1 :=
  Fast.Band.valid (r:=7) (k:=64) (s:=1) (by decide +kernel)
theorem rows841 : Fast.Chunk cfg 841 1 :=
  Fast.Band.valid (r:=7) (k:=65) (s:=1) (by decide +kernel)
theorem rows842 : Fast.Chunk cfg 842 1 :=
  Fast.Band.valid (r:=7) (k:=66) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
