import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows491 : Fast.Chunk cfg 491 2 :=
  Fast.Band.valid (r:=11) (k:=16) (s:=2) (by decide +kernel)
theorem rows493 : Fast.Chunk cfg 493 2 :=
  Fast.Band.valid (r:=11) (k:=20) (s:=2) (by decide +kernel)
theorem rows495 : Fast.Chunk cfg 495 2 :=
  Fast.Band.valid (r:=11) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127
