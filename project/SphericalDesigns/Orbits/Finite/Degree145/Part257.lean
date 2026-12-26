import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows771 : Fast.Chunk cfg 771 1 :=
  Fast.Band.valid (r:=12) (k:=56) (s:=2) (by decide +kernel)
theorem rows772 : Fast.Chunk cfg 772 1 :=
  Fast.Band.valid (r:=12) (k:=58) (s:=2) (by decide +kernel)
theorem rows773 : Fast.Chunk cfg 773 1 :=
  Fast.Band.valid (r:=12) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
