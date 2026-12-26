import SphericalDesigns.Orbits.Finite.Degree080.Inputs

namespace SphericalDesigns.Orbits.Degree080
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows42 : Fast.Chunk cfg 42 7 :=
  Fast.Band.valid (r:=0) (k:=43) (s:=1) (by decide +kernel)
theorem rows49 : Fast.Chunk cfg 49 7 :=
  Fast.Band.valid (r:=0) (k:=50) (s:=1) (by decide +kernel)
theorem rows56 : Fast.Chunk cfg 56 7 :=
  Fast.Band.valid (r:=0) (k:=57) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree080
