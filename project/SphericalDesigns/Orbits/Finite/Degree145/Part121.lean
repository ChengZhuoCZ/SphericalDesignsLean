import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows363 : Fast.Chunk cfg 363 1 :=
  Fast.Band.valid (r:=5) (k:=38) (s:=2) (by decide +kernel)
theorem rows364 : Fast.Chunk cfg 364 1 :=
  Fast.Band.valid (r:=5) (k:=40) (s:=2) (by decide +kernel)
theorem rows365 : Fast.Chunk cfg 365 1 :=
  Fast.Band.valid (r:=5) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
