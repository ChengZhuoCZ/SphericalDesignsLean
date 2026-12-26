import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows537 : Fast.Chunk cfg 537 1 :=
  Fast.Band.valid (r:=3) (k:=115) (s:=1) (by decide +kernel)
theorem rows538 : Fast.Chunk cfg 538 1 :=
  Fast.Band.valid (r:=3) (k:=116) (s:=1) (by decide +kernel)
theorem rows539 : Fast.Chunk cfg 539 1 :=
  Fast.Band.valid (r:=3) (k:=117) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
