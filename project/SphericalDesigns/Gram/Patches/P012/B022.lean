import SphericalDesigns.Gram.Patches.P012.Inputs

namespace SphericalDesigns.Construction.Gram.P012.B022
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false
noncomputable def vals0 : Array ℤ := #[
  Int.ofNat (wideNat% "AABILXxXlZEALdH0mHNc0tKSAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAHcZ2lsm8ZSO1cht25/4oZdAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAm+ugZV2Pkx6Iae6yABb5Y/AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAC8o1GKbCP2+EYb8397nKV0FAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAOKwLLFSjmdGPwOdytl0S9lo"),
  Int.ofNat (wideNat% "AAARMANptj56oIor/CEV2LMQAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABkjT4j1QqEiSMtZjS/RPVGAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAH2RvuS6V9bqgxls6dQmBIyAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAm/qmKNnZbv4i02vlwBAaTcAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAC9B9QLCn8zNy5rKFbQAB4no"),
  Int.ofNat (wideNat% "AAAPA5wcWyka+xP2cPNNLWXKAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABjHBmwZysUZjSP0otQytMeAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAIG/46a15PipAJzmGSxjRmYAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAnPmRVa+IHnOlyWWqj+dJ0X"),
  Int.ofNat (wideNat% "AAADi+Way0dQUvcADOgKLRUkAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAUvjebRsCVM0BlR/iPsG94AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABnnWa38quUTPVAjh6hLXrWAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAIC1Uwgi74TCIuzVfIbVKnc"),
  Int.ofNat (wideNat% "AAADGi99ipdG93kd1kD9w+QgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAUeu8MQ4fd1Q67Q4W+iir+AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABrPzY1m8EqVS2MZ/QNEpEC"),
  Int.ofNat (wideNat% "tsrLue0z4dSJpa4xCRegAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAELL51X9k2mF0wMwKHUSMAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAU2nKzx1+WQap/dPZ+WIfX"),
  Int.ofNat (wideNat% "l51GTcmJhuIoJcVqROYCAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAD6SMj6Lhiu7eroB60J6kN"),
  Int.ofNat (wideNat% "JIeByqzmZn3HIHFIgeTsAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA1e5/22RxuHWnSv5y7FGK"),
  Int.ofNat (wideNat% "Fs5hI+Z15OPEUd0iCIc2"),
  Int.ofNat (wideNat% "BhBf1lqzFi+wL37rAGD8")]
noncomputable def vals1 : Array ℤ := #[
  Int.ofNat (wideNat% "OEmAamjFxmQN+4VvwoWU"),
  Int.ofNat (wideNat% "Bk/+u5jqn7Y8b5aSqeEG"),
  0,
  0,
  0,
  0,
  0,
  0,
  0,
  0]
noncomputable def getLine : Sheet := fun e i => ((if e then vals1 else vals0)[i-792]?).getD 0

theorem f792 : getLine false 792 = Patch.fold 792 (patch.overlap 792) (data false) := by decide +kernel
theorem t792 : getLine true 792 = Patch.fold 792 (patch.overlap 792) (data true) := by decide +kernel
theorem line792 : patch.ready bank getLine 792 1 := Patch.one prepared f792 t792

theorem f793 : getLine false 793 = Patch.fold 793 (patch.overlap 793) (data false) := by decide +kernel
theorem t793 : getLine true 793 = Patch.fold 793 (patch.overlap 793) (data true) := by decide +kernel
theorem line793 : patch.ready bank getLine 793 1 := Patch.one prepared f793 t793

theorem f794 : getLine false 794 = Patch.fold 794 (patch.overlap 794) (data false) := by decide +kernel
theorem t794 : getLine true 794 = Patch.fold 794 (patch.overlap 794) (data true) := by decide +kernel
theorem line794 : patch.ready bank getLine 794 1 := Patch.one prepared f794 t794

theorem f795 : getLine false 795 = Patch.fold 795 (patch.overlap 795) (data false) := by decide +kernel
theorem t795 : getLine true 795 = Patch.fold 795 (patch.overlap 795) (data true) := by decide +kernel
theorem line795 : patch.ready bank getLine 795 1 := Patch.one prepared f795 t795

theorem f796 : getLine false 796 = Patch.fold 796 (patch.overlap 796) (data false) := by decide +kernel
theorem t796 : getLine true 796 = Patch.fold 796 (patch.overlap 796) (data true) := by decide +kernel
theorem line796 : patch.ready bank getLine 796 1 := Patch.one prepared f796 t796

theorem f797 : getLine false 797 = Patch.fold 797 (patch.overlap 797) (data false) := by decide +kernel
theorem t797 : getLine true 797 = Patch.fold 797 (patch.overlap 797) (data true) := by decide +kernel
theorem line797 : patch.ready bank getLine 797 1 := Patch.one prepared f797 t797

theorem f798 : getLine false 798 = Patch.fold 798 (patch.overlap 798) (data false) := by decide +kernel
theorem t798 : getLine true 798 = Patch.fold 798 (patch.overlap 798) (data true) := by decide +kernel
theorem line798 : patch.ready bank getLine 798 1 := Patch.one prepared f798 t798

theorem f799 : getLine false 799 = Patch.fold 799 (patch.overlap 799) (data false) := by decide +kernel
theorem t799 : getLine true 799 = Patch.fold 799 (patch.overlap 799) (data true) := by decide +kernel
theorem line799 : patch.ready bank getLine 799 1 := Patch.one prepared f799 t799

theorem f800 : getLine false 800 = Patch.fold 800 (patch.overlap 800) (data false) := by decide +kernel
theorem t800 : getLine true 800 = Patch.fold 800 (patch.overlap 800) (data true) := by decide +kernel
theorem line800 : patch.ready bank getLine 800 1 := Patch.one prepared f800 t800

theorem f801 : getLine false 801 = Patch.fold 801 (patch.overlap 801) (data false) := by decide +kernel
theorem t801 : getLine true 801 = Patch.fold 801 (patch.overlap 801) (data true) := by decide +kernel
theorem line801 : patch.ready bank getLine 801 1 := Patch.one prepared f801 t801
theorem done : patch.ready bank getLine 792 10 :=
  (Patch.append (Patch.append (Patch.append line792 line793) (Patch.append line794 (Patch.append line795 line796))) (Patch.append (Patch.append line797 line798) (Patch.append line799 (Patch.append line800 line801))))
end
end SphericalDesigns.Construction.Gram.P012.B022
