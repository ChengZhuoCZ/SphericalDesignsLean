import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows337 : Fast.Chunk cfg 337 3 :=
  Fast.Band.valid (r:=4) (k:=6) (s:=1) (by decide +kernel)
theorem rows340 : Fast.Chunk cfg 340 3 :=
  Fast.Band.valid (r:=4) (k:=9) (s:=1) (by decide +kernel)
theorem rows343 : Fast.Chunk cfg 343 3 :=
  Fast.Band.valid (r:=4) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094
