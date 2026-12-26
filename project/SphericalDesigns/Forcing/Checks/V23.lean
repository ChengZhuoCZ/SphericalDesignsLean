import SphericalDesigns.Forcing.Profile
import SphericalDesigns.Projector.Data.V23

namespace SphericalDesigns.Construction.Projector.V23
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem f0 : ∀ d : Fin 129, Forcing.stored limits 23 d.val 1 := by decide +kernel
theorem f1 : ∀ d : Fin 129, Forcing.stored limits 23 d.val 2 := by decide +kernel
theorem f2 : ∀ d : Fin 129, Forcing.stored limits 23 d.val 3 := by decide +kernel
theorem f3 : ∀ d : Fin 129, Forcing.stored limits 23 d.val 4 := by decide +kernel
theorem f4 : ∀ d : Fin 129, Forcing.stored limits 23 d.val 5 := by decide +kernel
theorem f5 : ∀ d : Fin 129, Forcing.stored limits 23 d.val 6 := by decide +kernel
theorem f6 : ∀ d : Fin 129, Forcing.stored limits 23 d.val 7 := by decide +kernel
theorem f7 : ∀ d : Fin 129, Forcing.stored limits 23 d.val 8 := by decide +kernel
theorem f8 : ∀ d : Fin 129, Forcing.stored limits 23 d.val 9 := by decide +kernel
theorem f9 : ∀ d : Fin 129, Forcing.stored limits 23 d.val 10 := by decide +kernel
theorem f10 : ∀ d : Fin 129, Forcing.stored limits 23 d.val 11 := by decide +kernel
theorem f11 : ∀ d : Fin 129, Forcing.stored limits 23 d.val 12 := by decide +kernel
theorem f12 : ∀ d : Fin 129, Forcing.stored limits 23 d.val 13 := by decide +kernel
theorem f13 : ∀ d : Fin 129, Forcing.stored limits 23 d.val 14 := by decide +kernel
theorem f14 : ∀ d : Fin 129, Forcing.stored limits 23 d.val 15 := by decide +kernel

theorem profile : Forcing.Profile 23 limits := by
  unfold Forcing.Profile
  refine ⟨by decide +kernel,?_,by decide +kernel⟩
  intro k
  fin_cases k
  · exact f0
  · exact f1
  · exact f2
  · exact f3
  · exact f4
  · exact f5
  · exact f6
  · exact f7
  · exact f8
  · exact f9
  · exact f10
  · exact f11
  · exact f12
  · exact f13
  · exact f14

end SphericalDesigns.Construction.Projector.V23
