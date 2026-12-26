import SphericalDesigns.Enclosure.Packed
import SphericalDesigns.Arc.Limits

/-! Indexing of sampling, integral and dual arguments in millionths. -/
namespace SphericalDesigns.Construction.Enclosure
open Arc

def dualStep (d : ℕ) := ((limits d).left+(limits d).right+10^6)/(2*10^6)
def dualPoint (d : ℕ) (plus : Bool) :=
  if plus then (limits d).center + dualStep d else (limits d).center - dualStep d
def location (k : ℕ) :=
  if k < 304 then (limits k).center
  else if h : k < 308 then (![1340,1560,1640,1830] (⟨k-304, by omega⟩ : Fin 4))*10^6
  else dualPoint ((k-308)/2) (k%2 == 1)

end SphericalDesigns.Construction.Enclosure
