import SphericalDesigns.Orbits.Finite.Degree088.Inputs

namespace SphericalDesigns.Orbits.Degree088
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows75 : Fast.Chunk cfg 75 5 :=
  Fast.Band.valid (r:=0) (k:=76) (s:=1) (by decide +kernel)
theorem rows80 : Fast.Chunk cfg 80 5 :=
  Fast.Band.valid (r:=0) (k:=81) (s:=1) (by decide +kernel)
theorem rows85 : Fast.Chunk cfg 85 3 :=
  Fast.Band.valid (r:=0) (k:=86) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree088
