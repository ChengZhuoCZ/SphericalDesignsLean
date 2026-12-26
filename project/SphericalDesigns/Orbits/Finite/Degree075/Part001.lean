import SphericalDesigns.Orbits.Finite.Degree075.Inputs

namespace SphericalDesigns.Orbits.Degree075
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows37 : Fast.Chunk cfg 37 14 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=2) (by decide +kernel)
theorem rows51 : Fast.Chunk cfg 51 14 :=
  Fast.Band.valid (r:=1) (k:=28) (s:=2) (by decide +kernel)
theorem rows65 : Fast.Chunk cfg 65 6 :=
  Fast.Band.valid (r:=1) (k:=56) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree075
