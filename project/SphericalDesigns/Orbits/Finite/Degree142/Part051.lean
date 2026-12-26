import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows153 : Fast.Chunk cfg 153 1 :=
  Fast.Band.valid (r:=1) (k:=11) (s:=1) (by decide +kernel)
theorem rows154 : Fast.Chunk cfg 154 1 :=
  Fast.Band.valid (r:=1) (k:=12) (s:=1) (by decide +kernel)
theorem rows155 : Fast.Chunk cfg 155 1 :=
  Fast.Band.valid (r:=1) (k:=13) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
