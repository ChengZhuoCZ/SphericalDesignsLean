import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows60 : Fast.Chunk cfg 60 2 :=
  Fast.Band.valid (r:=0) (k:=61) (s:=1) (by decide +kernel)
theorem rows62 : Fast.Chunk cfg 62 2 :=
  Fast.Band.valid (r:=0) (k:=63) (s:=1) (by decide +kernel)
theorem rows64 : Fast.Chunk cfg 64 2 :=
  Fast.Band.valid (r:=0) (k:=65) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102
