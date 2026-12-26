import SphericalDesigns.Gram.Patches.P037.Inputs

namespace SphericalDesigns.Construction.Gram.P037.B014
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false
noncomputable def vals0 : Array ℤ := #[
  Int.ofNat (wideNat% "0wt8Fxncf6rN0GDr////////////////////////////////////////////////////////////////////////////////////////////////////////+gHHZvR4jdLyhKDtHlU3GoAE////////////////////////////////////////////////////////////////////////////////////////////////////////1hFwkE6ecZqy3LzU78zp3ASl///////////////////////////////////////////////////////////////////////////////////////////////////////+43YhOfu+QmqYU43P5P2M7cuK///////////////////////////////////////////////////////////////////////////////////////////////////////4zZNu0LWL88ha9RYvtyOTrAOD///////////////////////////////////////////////////////////////////////////////////////////////////////R/JDphx0kTsX8PJAWeQt6T46///////////////////////////////////////////////////////////////////////////////////////////////////////7dG+1x9a3UMyRoLrbIqueXypoQ//////////////////////////////////////////////////////////////////////////////////////////////////////jlJnvK696JTgwqfA30gnyow8Y+/////////////////////////////////////////////////////////////////////////////////////////////////////9QPKWReMCjg9Nze15qifdKElBC+"),
  -Int.ofNat (wideNat% "AM34UN4cNMtMyEDfufNbRN16AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABm9BMz+1TCr/d1ESJhi+drZzAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAALM/DQfI4cHyZkdysIPB9ycV/AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABJEEpBgaQeOxzGJG0bh8lMUzyAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAHVtNpqLK2rDuo82cgtWx1YG6GAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAupmF3jS0KzHHSfttcEDyDUE4gAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAElSh5/daLIsVndXBN+RnbJiF0UAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAcf2uT/bfIzGK4wYrv2FQM5J6zl"),
  Int.ofNat (wideNat% "JXnxlNsJ3ZdBd41f/////////////////////////////////////////////////////////////////////////////////////////////////////////wfqwJqewOeQ71AG/e73lKby////////////////////////////////////////////////////////////////////////////////////////////////////////+Tg89gYCRBa6KXchAjq2UwJE////////////////////////////////////////////////////////////////////////////////////////////////////////0f23bBupVP1CDmMnawDDyJ/C///////////////////////////////////////////////////////////////////////////////////////////////////////+1hZhv5FZJOV7WEjIn8mv+Bv8///////////////////////////////////////////////////////////////////////////////////////////////////////4j1Mjgjo5ONi1Y2XigWNTz1KT///////////////////////////////////////////////////////////////////////////////////////////////////////Q9vQ4o+9/1o66Piq7uogvS/02//////////////////////////////////////////////////////////////////////////////////////////////////////7Z54pjwSz2IMlXL2fl8EWsPcjZ"),
  -Int.ofNat (wideNat% "ACEfhCe+cDHKysh4hip+qXZfAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAQjm1kz5QJSIBYvP0qCafOqqAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABzTGvFOzBIAVdnLmJILIkou9AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAALv9r1CKnf0FQaohWTgn6SeYQAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABLiJcH578Kbv4M0IKOpyE7eeyAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAHgHIVBN3MSn8C/Eqs3qTbIiy0AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAvKdWdlZq46htIB1pyNdj4+wxD"),
  Int.ofNat (wideNat% "BpMYFizqk0r8z/ij/////////////////////////////////////////////////////////////////////////////////////////////////////////9hSbWnxJhgcUg97ZXNIdvtY/////////////////////////////////////////////////////////////////////////////////////////////////////////upjDE2DkltS3qQPzXSSQWgt////////////////////////////////////////////////////////////////////////////////////////////////////////+KQ77uevJmwV5TfW4QlQWKZt////////////////////////////////////////////////////////////////////////////////////////////////////////0Fp3IyGlOEjqInC0zYNLhMqm///////////////////////////////////////////////////////////////////////////////////////////////////////+z2C4N+8V8Zt10y/Wx67FHN3X///////////////////////////////////////////////////////////////////////////////////////////////////////4ej0eqQjq90fec9ihXLkkeO4B"),
  -Int.ofNat (wideNat% "AAVEy60badkY6azWjK2nhpbvAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAACoi5fYzzBvPM3gcizBnKoyWAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAASVuNemCK0/ugpcH35kz+S1zAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB3m62HG2yJy5mm4MXqbULP25AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAMA65YVqlUyOfAjrJZgDx/8guAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABMXb9enmtB/URkevf2VLTH06R"),
  Int.ofNat (wideNat% "ASO2+0TpjmIS3EdS//////////////////////////////////////////////////////////////////////////////////////////////////////////m5MZCBpubk0x/02OgadEJk/////////////////////////////////////////////////////////////////////////////////////////////////////////9QV0xRL/TWAs1WotLM9mYh6/////////////////////////////////////////////////////////////////////////////////////////////////////////tYEJvLN0GLGMSxuLmySNwd+////////////////////////////////////////////////////////////////////////////////////////////////////////+HaJ4PNIl95gLZSfKq9W65wE////////////////////////////////////////////////////////////////////////////////////////////////////////z9BTPGafmMoPZc49mjrehJLi"),
  -Int.ofNat (wideNat% "AADUNT6Achv2x31+7MIBDhDfAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAahGxWH6FK6D64I/1DGi4HQAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAC4qGeONKTxkgFlk/YeZeWSEAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAS0VELbN7HM6dkVBggQk3WC8AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB4+L3aQe5f9xgu4+h5S6VGEC"),
  Int.ofNat (wideNat% "ADHyp7Ew3af+BeDj//////////////////////////////////////////////////////////////////////////////////////////////////////////8Eqp1NHmEtTkGoHKyOFjOb//////////////////////////////////////////////////////////////////////////////////////////////////////////khiNDYUlugLOONgApQRAR0/////////////////////////////////////////////////////////////////////////////////////////////////////////9FkEaoVVqHUCPz6rx+orxAv/////////////////////////////////////////////////////////////////////////////////////////////////////////tI0cNs8CArNaMxfCDeHrjbR"),
  -Int.ofNat (wideNat% "AAAhAsitK6AaJfV9kCyx14V7AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAEH/4gIWtLCKNC8hZsvIbEVAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAcuW7AjRz8wetJG5WmUA19/AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAC7VvDPXATrnshEwJSssLs/S"),
  Int.ofNat (wideNat% "AAhu6GhUMLHoEHyM///////////////////////////////////////////////////////////////////////////////////////////////////////////ZLvrs4ay+CzIPJyPPjCAk//////////////////////////////////////////////////////////////////////////////////////////////////////////7wa5wIA92VROT/o9HfK1cx//////////////////////////////////////////////////////////////////////////////////////////////////////////jNO1NN8ciptgUlbN9m6jGJ"),
  -Int.ofNat (wideNat% "AAAFD74rM5w5NYHHuxBRpsDtAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAoemH9ZRttNP3xdssHdU3+AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAEZ3rwp7IDoNQKATx4ViJ6D"),
  Int.ofNat (wideNat% "AAFkvr+5kBwJFAG9///////////////////////////////////////////////////////////////////////////////////////////////////////////6R3QwpBTHGI6eOUDjRmO4///////////////////////////////////////////////////////////////////////////////////////////////////////////X+ZOKBu4uL61acpR+FXN3"),
  -Int.ofNat (wideNat% "uhXSU84nT1zMaKAaDx33AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAF0CV/Xta6vvxeXlMaw8MJ"),
  Int.ofNat (wideNat% "AAA5znRl3VXm6r3V////////////////////////////////////////////////////////////////////////////////////////////////////////////Lq9i3jlpA63awlzDyGbW"),
  -Int.ofNat (wideNat% "F0SIcAmhGrLqR20IhYoA"),
  Int.ofNat (wideNat% "AAAJomi7pOOmfHT5")]
noncomputable def vals1 : Array ℤ := #[
  -Int.ofNat (wideNat% "AAMPib/fUZZCW2VUo8K5qOnyAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABb2Q/9q7uaE8GU1DpH5ain+AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAJmdIeaDc5jhu9CVyPdPyurAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA8xObqKaHH2+XuP588uBtMGJAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAF6+kxATdy2zKPPKtYvScQApN"),
  Int.ofNat (wideNat% "WaQq6TVmh2POmOcpb6Uh//////////////////////////////////////////////////////////////////////////////////////////////////////////xQcHfX8BejwSWC6gKg7xdQ/////////////////////////////////////////////////////////////////////////////////////////////////////////+eTr2BsJEuiKB2X64yoWHF4/////////////////////////////////////////////////////////////////////////////////////////////////////////2SCqOUbUcwP+uoTyNhhrskT/////////////////////////////////////////////////////////////////////////////////////////////////////////DEVFDGsux61inFyVHnKK+V/"),
  -Int.ofNat (wideNat% "AAB9pPpwKl/mKZX9shftKxQKAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAOum3vv09B6WKC9hKF95YUHAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABih0YWYpqoFoJj5OnxtsOQ6AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAJvo5rWigwvQfuU5xkJaxDqy"),
  Int.ofNat (wideNat% "Dpd7uFueP/N8UCLWPDIm//////////////////////////////////////////////////////////////////////////////////////////////////////////9pgS+97uuiNFrTOnZBGwmg//////////////////////////////////////////////////////////////////////////////////////////////////////////wazdvMG2UmecLK0Tv9OIDp/////////////////////////////////////////////////////////////////////////////////////////////////////////+czZdXmofP2p9IZzIZfAnrD"),
  -Int.ofNat (wideNat% "AAAT2ekpqj31IPpDL1+lCAmWAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAACU7Vzbe9Cs0+aWNmvuRJnUAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAPkQgOpMNXb6MCvDaFe+zW7"),
  Int.ofNat (wideNat% "AlOTkD1KpWzIpaBpi+g9///////////////////////////////////////////////////////////////////////////////////////////////////////////oXDz6CfIRzMN3SaIDcXAK//////////////////////////////////////////////////////////////////////////////////////////////////////////9jXbpfnDgRYcAwCZWmfllK"),
  -Int.ofNat (wideNat% "AAAC984nD+HdoFj/j9fNPAieAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAWRB7GaZJ5G85922fT3t6M"),
  Int.ofNat (wideNat% "AFYcSaKVbO1zup+bbUwQ///////////////////////////////////////////////////////////////////////////////////////////////////////////8bptKmYyfylfkasZjn4Zn"),
  -Int.ofNat (wideNat% "ZUXWStCM4BWTaRz+atXw"),
  Int.ofNat (wideNat% "AA5NTHktOYe40uTIomHN"),
  0,
  0,
  0,
  0,
  0,
  0,
  0]
noncomputable def getLine : Sheet := fun e i => ((if e then vals1 else vals0)[i-504]?).getD 0

theorem f504 : getLine false 504 = Patch.fold 504 (patch.overlap 504) (data false) := by decide +kernel
theorem t504 : getLine true 504 = Patch.fold 504 (patch.overlap 504) (data true) := by decide +kernel
theorem line504 : patch.ready bank getLine 504 1 := Patch.one prepared f504 t504

theorem f505 : getLine false 505 = Patch.fold 505 (patch.overlap 505) (data false) := by decide +kernel
theorem t505 : getLine true 505 = Patch.fold 505 (patch.overlap 505) (data true) := by decide +kernel
theorem line505 : patch.ready bank getLine 505 1 := Patch.one prepared f505 t505

theorem f506 : getLine false 506 = Patch.fold 506 (patch.overlap 506) (data false) := by decide +kernel
theorem t506 : getLine true 506 = Patch.fold 506 (patch.overlap 506) (data true) := by decide +kernel
theorem line506 : patch.ready bank getLine 506 1 := Patch.one prepared f506 t506

theorem f507 : getLine false 507 = Patch.fold 507 (patch.overlap 507) (data false) := by decide +kernel
theorem t507 : getLine true 507 = Patch.fold 507 (patch.overlap 507) (data true) := by decide +kernel
theorem line507 : patch.ready bank getLine 507 1 := Patch.one prepared f507 t507

theorem f508 : getLine false 508 = Patch.fold 508 (patch.overlap 508) (data false) := by decide +kernel
theorem t508 : getLine true 508 = Patch.fold 508 (patch.overlap 508) (data true) := by decide +kernel
theorem line508 : patch.ready bank getLine 508 1 := Patch.one prepared f508 t508

theorem f509 : getLine false 509 = Patch.fold 509 (patch.overlap 509) (data false) := by decide +kernel
theorem t509 : getLine true 509 = Patch.fold 509 (patch.overlap 509) (data true) := by decide +kernel
theorem line509 : patch.ready bank getLine 509 1 := Patch.one prepared f509 t509

theorem f510 : getLine false 510 = Patch.fold 510 (patch.overlap 510) (data false) := by decide +kernel
theorem t510 : getLine true 510 = Patch.fold 510 (patch.overlap 510) (data true) := by decide +kernel
theorem line510 : patch.ready bank getLine 510 1 := Patch.one prepared f510 t510

theorem f511 : getLine false 511 = Patch.fold 511 (patch.overlap 511) (data false) := by decide +kernel
theorem t511 : getLine true 511 = Patch.fold 511 (patch.overlap 511) (data true) := by decide +kernel
theorem line511 : patch.ready bank getLine 511 1 := Patch.one prepared f511 t511

theorem f512 : getLine false 512 = Patch.fold 512 (patch.overlap 512) (data false) := by decide +kernel
theorem t512 : getLine true 512 = Patch.fold 512 (patch.overlap 512) (data true) := by decide +kernel
theorem line512 : patch.ready bank getLine 512 1 := Patch.one prepared f512 t512

theorem f513 : getLine false 513 = Patch.fold 513 (patch.overlap 513) (data false) := by decide +kernel
theorem t513 : getLine true 513 = Patch.fold 513 (patch.overlap 513) (data true) := by decide +kernel
theorem line513 : patch.ready bank getLine 513 1 := Patch.one prepared f513 t513

theorem f514 : getLine false 514 = Patch.fold 514 (patch.overlap 514) (data false) := by decide +kernel
theorem t514 : getLine true 514 = Patch.fold 514 (patch.overlap 514) (data true) := by decide +kernel
theorem line514 : patch.ready bank getLine 514 1 := Patch.one prepared f514 t514

theorem f515 : getLine false 515 = Patch.fold 515 (patch.overlap 515) (data false) := by decide +kernel
theorem t515 : getLine true 515 = Patch.fold 515 (patch.overlap 515) (data true) := by decide +kernel
theorem line515 : patch.ready bank getLine 515 1 := Patch.one prepared f515 t515

theorem f516 : getLine false 516 = Patch.fold 516 (patch.overlap 516) (data false) := by decide +kernel
theorem t516 : getLine true 516 = Patch.fold 516 (patch.overlap 516) (data true) := by decide +kernel
theorem line516 : patch.ready bank getLine 516 1 := Patch.one prepared f516 t516

theorem f517 : getLine false 517 = Patch.fold 517 (patch.overlap 517) (data false) := by decide +kernel
theorem t517 : getLine true 517 = Patch.fold 517 (patch.overlap 517) (data true) := by decide +kernel
theorem line517 : patch.ready bank getLine 517 1 := Patch.one prepared f517 t517

theorem f518 : getLine false 518 = Patch.fold 518 (patch.overlap 518) (data false) := by decide +kernel
theorem t518 : getLine true 518 = Patch.fold 518 (patch.overlap 518) (data true) := by decide +kernel
theorem line518 : patch.ready bank getLine 518 1 := Patch.one prepared f518 t518

theorem f519 : getLine false 519 = Patch.fold 519 (patch.overlap 519) (data false) := by decide +kernel
theorem t519 : getLine true 519 = Patch.fold 519 (patch.overlap 519) (data true) := by decide +kernel
theorem line519 : patch.ready bank getLine 519 1 := Patch.one prepared f519 t519

theorem f520 : getLine false 520 = Patch.fold 520 (patch.overlap 520) (data false) := by decide +kernel
theorem t520 : getLine true 520 = Patch.fold 520 (patch.overlap 520) (data true) := by decide +kernel
theorem line520 : patch.ready bank getLine 520 1 := Patch.one prepared f520 t520
theorem done : patch.ready bank getLine 504 17 :=
  (Patch.append (Patch.append (Patch.append (Patch.append line504 line505) (Patch.append line506 line507)) (Patch.append (Patch.append line508 line509) (Patch.append line510 line511))) (Patch.append (Patch.append (Patch.append line512 line513) (Patch.append line514 line515)) (Patch.append (Patch.append line516 line517) (Patch.append line518 (Patch.append line519 line520)))))
end
end SphericalDesigns.Construction.Gram.P037.B014
