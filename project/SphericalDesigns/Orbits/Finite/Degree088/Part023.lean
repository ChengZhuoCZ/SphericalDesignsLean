import SphericalDesigns.Orbits.Finite.Degree088.Inputs

namespace SphericalDesigns.Orbits.Degree088
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows340 : Fast.Chunk cfg 340 4 :=
  Fast.Band.valid (r:=4) (k:=45) (s:=1) (by decide +kernel)
theorem rows344 : Fast.Chunk cfg 344 5 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=1) (by decide +kernel)
theorem rows349 : Fast.Chunk cfg 349 5 :=
  Fast.Band.valid (r:=5) (k:=5) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree088
