import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows384 : Fast.Chunk cfg 384 1 :=
  Fast.Band.valid (r:=5) (k:=80) (s:=2) (by decide +kernel)
theorem rows385 : Fast.Chunk cfg 385 1 :=
  Fast.Band.valid (r:=5) (k:=82) (s:=2) (by decide +kernel)
theorem rows386 : Fast.Chunk cfg 386 1 :=
  Fast.Band.valid (r:=5) (k:=84) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
