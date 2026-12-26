import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows552 : Fast.Chunk cfg 552 2 :=
  Fast.Band.valid (r:=13) (k:=40) (s:=2) (by decide +kernel)
theorem rows554 : Fast.Chunk cfg 554 2 :=
  Fast.Band.valid (r:=13) (k:=44) (s:=2) (by decide +kernel)
theorem rows556 : Fast.Chunk cfg 556 2 :=
  Fast.Band.valid (r:=13) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
