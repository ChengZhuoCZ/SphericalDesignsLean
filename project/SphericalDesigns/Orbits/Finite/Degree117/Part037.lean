import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows111 : Fast.Chunk cfg 111 1 :=
  Fast.Band.valid (r:=1) (k:=106) (s:=2) (by decide +kernel)
theorem rows112 : Fast.Chunk cfg 112 1 :=
  Fast.Band.valid (r:=1) (k:=108) (s:=2) (by decide +kernel)
theorem rows113 : Fast.Chunk cfg 113 1 :=
  Fast.Band.valid (r:=1) (k:=110) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
