import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows717 : Fast.Chunk cfg 717 1 :=
  Fast.Band.valid (r:=6) (k:=76) (s:=1) (by decide +kernel)
theorem rows718 : Fast.Chunk cfg 718 1 :=
  Fast.Band.valid (r:=6) (k:=77) (s:=1) (by decide +kernel)
theorem rows719 : Fast.Chunk cfg 719 1 :=
  Fast.Band.valid (r:=6) (k:=78) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
