import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows151 : Fast.Chunk cfg 151 3 :=
  Fast.Band.valid (r:=1) (k:=57) (s:=1) (by decide +kernel)
theorem rows154 : Fast.Chunk cfg 154 3 :=
  Fast.Band.valid (r:=1) (k:=60) (s:=1) (by decide +kernel)
theorem rows157 : Fast.Chunk cfg 157 3 :=
  Fast.Band.valid (r:=1) (k:=63) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094
