import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows948 : Fast.Chunk cfg 948 1 :=
  Fast.Band.valid (r:=9) (k:=40) (s:=1) (by decide +kernel)
theorem rows949 : Fast.Chunk cfg 949 1 :=
  Fast.Band.valid (r:=9) (k:=41) (s:=1) (by decide +kernel)
theorem rows950 : Fast.Chunk cfg 950 1 :=
  Fast.Band.valid (r:=9) (k:=42) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140
