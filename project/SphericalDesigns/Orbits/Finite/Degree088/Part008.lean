import SphericalDesigns.Orbits.Finite.Degree088.Inputs

namespace SphericalDesigns.Orbits.Degree088
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows118 : Fast.Chunk cfg 118 5 :=
  Fast.Band.valid (r:=1) (k:=30) (s:=1) (by decide +kernel)
theorem rows123 : Fast.Chunk cfg 123 5 :=
  Fast.Band.valid (r:=1) (k:=35) (s:=1) (by decide +kernel)
theorem rows128 : Fast.Chunk cfg 128 5 :=
  Fast.Band.valid (r:=1) (k:=40) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree088
