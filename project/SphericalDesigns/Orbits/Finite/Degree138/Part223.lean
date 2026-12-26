import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows669 : Fast.Chunk cfg 669 1 :=
  Fast.Band.valid (r:=5) (k:=75) (s:=1) (by decide +kernel)
theorem rows670 : Fast.Chunk cfg 670 1 :=
  Fast.Band.valid (r:=5) (k:=76) (s:=1) (by decide +kernel)
theorem rows671 : Fast.Chunk cfg 671 1 :=
  Fast.Band.valid (r:=5) (k:=77) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
