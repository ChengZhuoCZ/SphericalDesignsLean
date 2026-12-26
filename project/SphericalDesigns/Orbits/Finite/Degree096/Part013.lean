import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows117 : Fast.Chunk cfg 117 3 :=
  Fast.Band.valid (r:=1) (k:=21) (s:=1) (by decide +kernel)
theorem rows120 : Fast.Chunk cfg 120 3 :=
  Fast.Band.valid (r:=1) (k:=24) (s:=1) (by decide +kernel)
theorem rows123 : Fast.Chunk cfg 123 3 :=
  Fast.Band.valid (r:=1) (k:=27) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
