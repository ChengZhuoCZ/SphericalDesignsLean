import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows606 : Fast.Chunk cfg 606 1 :=
  Fast.Band.valid (r:=4) (k:=67) (s:=1) (by decide +kernel)
theorem rows607 : Fast.Chunk cfg 607 1 :=
  Fast.Band.valid (r:=4) (k:=68) (s:=1) (by decide +kernel)
theorem rows608 : Fast.Chunk cfg 608 1 :=
  Fast.Band.valid (r:=4) (k:=69) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
