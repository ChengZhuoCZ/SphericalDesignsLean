import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows993 : Fast.Chunk cfg 993 1 :=
  Fast.Band.valid (r:=14) (k:=0) (s:=1) (by decide +kernel)
theorem rows994 : Fast.Chunk cfg 994 1 :=
  Fast.Band.valid (r:=14) (k:=1) (s:=1) (by decide +kernel)
theorem rows995 : Fast.Chunk cfg 995 1 :=
  Fast.Band.valid (r:=14) (k:=2) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
