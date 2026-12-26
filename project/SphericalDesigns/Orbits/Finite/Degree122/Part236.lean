import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows708 : Fast.Chunk cfg 708 1 :=
  Fast.Band.valid (r:=7) (k:=16) (s:=1) (by decide +kernel)
theorem rows709 : Fast.Chunk cfg 709 1 :=
  Fast.Band.valid (r:=7) (k:=17) (s:=1) (by decide +kernel)
theorem rows710 : Fast.Chunk cfg 710 1 :=
  Fast.Band.valid (r:=7) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
