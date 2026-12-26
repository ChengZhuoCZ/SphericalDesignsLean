import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows65 : Fast.Chunk cfg 65 2 :=
  Fast.Band.valid (r:=1) (k:=4) (s:=2) (by decide +kernel)
theorem rows67 : Fast.Chunk cfg 67 2 :=
  Fast.Band.valid (r:=1) (k:=8) (s:=2) (by decide +kernel)
theorem rows69 : Fast.Chunk cfg 69 2 :=
  Fast.Band.valid (r:=1) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127
