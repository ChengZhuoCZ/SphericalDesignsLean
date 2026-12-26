import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows197 : Fast.Chunk cfg 197 2 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=1) (by decide +kernel)
theorem rows199 : Fast.Chunk cfg 199 2 :=
  Fast.Band.valid (r:=2) (k:=2) (s:=1) (by decide +kernel)
theorem rows201 : Fast.Chunk cfg 201 2 :=
  Fast.Band.valid (r:=2) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102
