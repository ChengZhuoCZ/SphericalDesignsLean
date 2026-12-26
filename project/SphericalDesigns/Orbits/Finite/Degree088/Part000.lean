import SphericalDesigns.Orbits.Finite.Degree088.Inputs

namespace SphericalDesigns.Orbits.Degree088
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows0 : Fast.Chunk cfg 0 5 :=
  Fast.Band.valid (r:=0) (k:=1) (s:=1) (by decide +kernel)
theorem rows5 : Fast.Chunk cfg 5 5 :=
  Fast.Band.valid (r:=0) (k:=6) (s:=1) (by decide +kernel)
theorem rows10 : Fast.Chunk cfg 10 5 :=
  Fast.Band.valid (r:=0) (k:=11) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree088
