import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows605 : Fast.Chunk cfg 605 3 :=
  Fast.Band.valid (r:=9) (k:=21) (s:=1) (by decide +kernel)
theorem rows608 : Fast.Chunk cfg 608 1 :=
  Fast.Band.valid (r:=9) (k:=24) (s:=1) (by decide +kernel)
theorem rows609 : Fast.Chunk cfg 609 3 :=
  Fast.Band.valid (r:=10) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
