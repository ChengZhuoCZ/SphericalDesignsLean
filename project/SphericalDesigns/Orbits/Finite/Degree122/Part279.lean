import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows837 : Fast.Chunk cfg 837 1 :=
  Fast.Band.valid (r:=9) (k:=19) (s:=1) (by decide +kernel)
theorem rows838 : Fast.Chunk cfg 838 1 :=
  Fast.Band.valid (r:=9) (k:=20) (s:=1) (by decide +kernel)
theorem rows839 : Fast.Chunk cfg 839 1 :=
  Fast.Band.valid (r:=9) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
