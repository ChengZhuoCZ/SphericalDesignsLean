import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows522 : Fast.Chunk cfg 522 1 :=
  Fast.Band.valid (r:=7) (k:=108) (s:=2) (by decide +kernel)
theorem rows523 : Fast.Chunk cfg 523 1 :=
  Fast.Band.valid (r:=7) (k:=110) (s:=2) (by decide +kernel)
theorem rows524 : Fast.Chunk cfg 524 1 :=
  Fast.Band.valid (r:=7) (k:=112) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
