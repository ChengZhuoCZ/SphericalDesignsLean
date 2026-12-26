import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows837 : Fast.Chunk cfg 837 1 :=
  Fast.Band.valid (r:=19) (k:=42) (s:=2) (by decide +kernel)
theorem rows838 : Fast.Chunk cfg 838 1 :=
  Fast.Band.valid (r:=19) (k:=44) (s:=2) (by decide +kernel)
theorem rows839 : Fast.Chunk cfg 839 1 :=
  Fast.Band.valid (r:=20) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
