import SphericalDesigns.Orbits.Finite.Degree088.Inputs

namespace SphericalDesigns.Orbits.Degree088
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows148 : Fast.Chunk cfg 148 5 :=
  Fast.Band.valid (r:=1) (k:=60) (s:=1) (by decide +kernel)
theorem rows153 : Fast.Chunk cfg 153 5 :=
  Fast.Band.valid (r:=1) (k:=65) (s:=1) (by decide +kernel)
theorem rows158 : Fast.Chunk cfg 158 5 :=
  Fast.Band.valid (r:=1) (k:=70) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree088
