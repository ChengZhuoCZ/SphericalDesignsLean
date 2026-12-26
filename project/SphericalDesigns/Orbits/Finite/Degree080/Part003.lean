import SphericalDesigns.Orbits.Finite.Degree080.Inputs

namespace SphericalDesigns.Orbits.Degree080
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows63 : Fast.Chunk cfg 63 7 :=
  Fast.Band.valid (r:=0) (k:=64) (s:=1) (by decide +kernel)
theorem rows70 : Fast.Chunk cfg 70 7 :=
  Fast.Band.valid (r:=0) (k:=71) (s:=1) (by decide +kernel)
theorem rows77 : Fast.Chunk cfg 77 3 :=
  Fast.Band.valid (r:=0) (k:=78) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree080
