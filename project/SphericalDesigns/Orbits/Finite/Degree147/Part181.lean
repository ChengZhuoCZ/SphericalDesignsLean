import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows543 : Fast.Chunk cfg 543 1 :=
  Fast.Band.valid (r:=9) (k:=44) (s:=2) (by decide +kernel)
theorem rows544 : Fast.Chunk cfg 544 1 :=
  Fast.Band.valid (r:=9) (k:=46) (s:=2) (by decide +kernel)
theorem rows545 : Fast.Chunk cfg 545 1 :=
  Fast.Band.valid (r:=9) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147
