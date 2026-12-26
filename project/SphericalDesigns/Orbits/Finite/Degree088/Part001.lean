import SphericalDesigns.Orbits.Finite.Degree088.Inputs

namespace SphericalDesigns.Orbits.Degree088
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows15 : Fast.Chunk cfg 15 5 :=
  Fast.Band.valid (r:=0) (k:=16) (s:=1) (by decide +kernel)
theorem rows20 : Fast.Chunk cfg 20 5 :=
  Fast.Band.valid (r:=0) (k:=21) (s:=1) (by decide +kernel)
theorem rows25 : Fast.Chunk cfg 25 5 :=
  Fast.Band.valid (r:=0) (k:=26) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree088
