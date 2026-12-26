import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows363 : Fast.Chunk cfg 363 1 :=
  Fast.Band.valid (r:=2) (k:=78) (s:=1) (by decide +kernel)
theorem rows364 : Fast.Chunk cfg 364 1 :=
  Fast.Band.valid (r:=2) (k:=79) (s:=1) (by decide +kernel)
theorem rows365 : Fast.Chunk cfg 365 1 :=
  Fast.Band.valid (r:=2) (k:=80) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
