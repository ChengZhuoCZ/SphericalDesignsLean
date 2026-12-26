import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows101 : Fast.Chunk cfg 101 2 :=
  Fast.Band.valid (r:=1) (k:=76) (s:=2) (by decide +kernel)
theorem rows103 : Fast.Chunk cfg 103 2 :=
  Fast.Band.valid (r:=1) (k:=80) (s:=2) (by decide +kernel)
theorem rows105 : Fast.Chunk cfg 105 2 :=
  Fast.Band.valid (r:=1) (k:=84) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127
