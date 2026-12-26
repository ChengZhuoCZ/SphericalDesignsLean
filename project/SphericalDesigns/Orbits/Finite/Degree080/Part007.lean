import SphericalDesigns.Orbits.Finite.Degree080.Inputs

namespace SphericalDesigns.Orbits.Degree080
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows143 : Fast.Chunk cfg 143 7 :=
  Fast.Band.valid (r:=1) (k:=63) (s:=1) (by decide +kernel)
theorem rows150 : Fast.Chunk cfg 150 1 :=
  Fast.Band.valid (r:=1) (k:=70) (s:=1) (by decide +kernel)
theorem rows151 : Fast.Chunk cfg 151 7 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree080
