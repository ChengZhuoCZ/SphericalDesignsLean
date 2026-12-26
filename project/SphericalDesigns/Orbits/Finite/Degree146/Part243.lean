import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows729 : Fast.Chunk cfg 729 1 :=
  Fast.Band.valid (r:=5) (k:=75) (s:=1) (by decide +kernel)
theorem rows730 : Fast.Chunk cfg 730 1 :=
  Fast.Band.valid (r:=5) (k:=76) (s:=1) (by decide +kernel)
theorem rows731 : Fast.Chunk cfg 731 1 :=
  Fast.Band.valid (r:=5) (k:=77) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
