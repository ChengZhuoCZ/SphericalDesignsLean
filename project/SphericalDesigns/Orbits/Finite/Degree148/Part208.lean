import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows624 : Fast.Chunk cfg 624 1 :=
  Fast.Band.valid (r:=4) (k:=89) (s:=1) (by decide +kernel)
theorem rows625 : Fast.Chunk cfg 625 1 :=
  Fast.Band.valid (r:=4) (k:=90) (s:=1) (by decide +kernel)
theorem rows626 : Fast.Chunk cfg 626 1 :=
  Fast.Band.valid (r:=4) (k:=91) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
