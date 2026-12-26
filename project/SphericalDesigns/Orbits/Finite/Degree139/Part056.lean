import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows333 : Fast.Chunk cfg 333 2 :=
  Fast.Band.valid (r:=5) (k:=68) (s:=2) (by decide +kernel)
theorem rows335 : Fast.Chunk cfg 335 2 :=
  Fast.Band.valid (r:=5) (k:=72) (s:=2) (by decide +kernel)
theorem rows337 : Fast.Chunk cfg 337 2 :=
  Fast.Band.valid (r:=5) (k:=76) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139
