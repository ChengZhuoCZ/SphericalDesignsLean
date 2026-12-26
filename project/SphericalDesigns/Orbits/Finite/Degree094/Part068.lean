import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows601 : Fast.Chunk cfg 601 3 :=
  Fast.Band.valid (r:=10) (k:=12) (s:=1) (by decide +kernel)
theorem rows604 : Fast.Chunk cfg 604 3 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=1) (by decide +kernel)
theorem rows607 : Fast.Chunk cfg 607 3 :=
  Fast.Band.valid (r:=11) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094
