import SphericalDesigns.Orbits.Finite.Degree088.Inputs

namespace SphericalDesigns.Orbits.Degree088
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows88 : Fast.Chunk cfg 88 5 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=1) (by decide +kernel)
theorem rows93 : Fast.Chunk cfg 93 5 :=
  Fast.Band.valid (r:=1) (k:=5) (s:=1) (by decide +kernel)
theorem rows98 : Fast.Chunk cfg 98 5 :=
  Fast.Band.valid (r:=1) (k:=10) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree088
