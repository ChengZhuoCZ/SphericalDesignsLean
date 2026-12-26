import SphericalDesigns.Gram.Patches.P000.Inputs

namespace SphericalDesigns.Construction.Gram.P000.B012
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false
noncomputable def vals0 : Array ℤ := #[
  -Int.ofNat (wideNat% "AA0AiUBomd1XWxU4kbSp/////////////////////////////////////////////////////////////////////////////////////////////////////////+AmDufZ5b5TJ5QfCfTSnYwH/////////////////////////////////////////////////////////////////////////////////////////////////////////s11ZTy5EQsBGhkQyt14+sUF////////////////////////////////////////////////////////////////////////////////////////////////////////9wtbueFfB8K47faRHpRnA+Q0////////////////////////////////////////////////////////////////////////////////////////////////////////vkf9cKbNy2tFNHGkZU7ObbDK///////////////////////////////////////////////////////////////////////////////////////////////////////+JGm4nacIUAZcxuG3hJ5K3aed///////////////////////////////////////////////////////////////////////////////////////////////////////yuKNiZQ3GoEpDj0vyCutvYdEK"),
  -Int.ofNat (wideNat% "AAAMhmij9WOvOvGN0Jm5mRW8/////////////////////////////////////////////////////////////////////////////////////////////////////////9YgVKi585Gfszl1iw57zjEe/////////////////////////////////////////////////////////////////////////////////////////////////////////sVnBZyguwsYxCAYQLhDDpXA////////////////////////////////////////////////////////////////////////////////////////////////////////9ufvq99AlYyOshTwxVR4p+aM////////////////////////////////////////////////////////////////////////////////////////////////////////vamnRHf6O/V2VV085n+b+jS5///////////////////////////////////////////////////////////////////////////////////////////////////////+IuePpCCpvH7yJ2vk0skKBzhn"),
  -Int.ofNat (wideNat% "AAHwt7YBXtYSEStq7Izg//////////////////////////////////////////////////////////////////////////////////////////////////////////uLUi14XiGARN04xRbKrgyR/////////////////////////////////////////////////////////////////////////////////////////////////////////9Uc8S+liC8HmSCmRihVJVpo/////////////////////////////////////////////////////////////////////////////////////////////////////////r8+nRHIkstmSHPicZFW20nw////////////////////////////////////////////////////////////////////////////////////////////////////////9s44DD9QmwjcoFjEWNGKOWpl////////////////////////////////////////////////////////////////////////////////////////////////////////vXZ51hR3epcCqbiqJ/3oWEJt"),
  -Int.ofNat (wideNat% "AAABxK7hBFKAJdYva4Gs5S+b//////////////////////////////////////////////////////////////////////////////////////////////////////////otkA+S6JS6hm9uhTS0JfB2/////////////////////////////////////////////////////////////////////////////////////////////////////////9RBsfXRLM/xLwmknkqVWc4i/////////////////////////////////////////////////////////////////////////////////////////////////////////rxLJhY88xJHFVAUaVRzSI5p////////////////////////////////////////////////////////////////////////////////////////////////////////9sax7Mzwtp5ZUjzKUqVyA117"),
  -Int.ofNat (wideNat% "AABJKibP1Qf5VFwLfCnx//////////////////////////////////////////////////////////////////////////////////////////////////////////9iY5SfDfsUSg1MpmOLPBgJ//////////////////////////////////////////////////////////////////////////////////////////////////////////oS2c8Xhy0qUux3M77ptYRl/////////////////////////////////////////////////////////////////////////////////////////////////////////9OtDUr8bA4LpVZpnFNCldCE/////////////////////////////////////////////////////////////////////////////////////////////////////////rq9lsyU+tnfxRo2oNwyEEF+"),
  -Int.ofNat (wideNat% "Pw8Z0c0QMvy2w1vN3B2E//////////////////////////////////////////////////////////////////////////////////////////////////////////8zsKSGPSZGNTaKg29+7rIY//////////////////////////////////////////////////////////////////////////////////////////////////////////oA1lkM6xFv624OPDUoB9Rs/////////////////////////////////////////////////////////////////////////////////////////////////////////9OfnijYC+Fp8dTn7TEY4AhU"),
  -Int.ofNat (wideNat% "AAAKofcNpnoTywISIGIY///////////////////////////////////////////////////////////////////////////////////////////////////////////qhhQGfJ809a+wJDzJwH0U//////////////////////////////////////////////////////////////////////////////////////////////////////////8xQRNKczaphx+sVILTBlXT//////////////////////////////////////////////////////////////////////////////////////////////////////////n1t4clmdCKVp2GwwbrfpAt"),
  -Int.ofNat (wideNat% "CJ9YBYKMlBCBRNNHkxPl///////////////////////////////////////////////////////////////////////////////////////////////////////////kZETmDadQLqcQ/HSo7w5w//////////////////////////////////////////////////////////////////////////////////////////////////////////8wjIQwbJGKTCrLuFlreLu7"),
  -Int.ofNat (wideNat% "AAABgu1JY71fTt7On+zX///////////////////////////////////////////////////////////////////////////////////////////////////////////9IN69TnGxXYyfkkbLrfSP///////////////////////////////////////////////////////////////////////////////////////////////////////////kW2dIB8xigrEhKmjT/q8h"),
  -Int.ofNat (wideNat% "AR+CVeScWaOTFIH0WOyc///////////////////////////////////////////////////////////////////////////////////////////////////////////8UuyIcocVlzchCvYuHpjI"),
  -Int.ofNat (wideNat% "MjvbF9TfujUxUSTC////////////////////////////////////////////////////////////////////////////////////////////////////////////s6g24EKiPvXXTLljVwpO"),
  -Int.ofNat (wideNat% "ACKEQVET3qk4cOPVqvXt"),
  -Int.ofNat (wideNat% "Bxbh+Xil4ldUKbAj")]
noncomputable def vals1 : Array ℤ := #[
  -Int.ofNat (wideNat% "AACbCC+gwGTmjCCfDZfs///////////////////////////////////////////////////////////////////////////////////////////////////////////aIZaZqbqgKitXap9J5TN6//////////////////////////////////////////////////////////////////////////////////////////////////////////7oIQKFNpJ4R4JLYOTFGicN//////////////////////////////////////////////////////////////////////////////////////////////////////////fPlRzOsCda7iCOQ1HrXn8x"),
  Int.ofNat (wideNat% "AAAErsPIqcATfbrZ0raK/ju5AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAlYsvkII2caZdVWmpqhoUlAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAEf9+j1UPIIwH7ZJRMhFZU9"),
  -Int.ofNat (wideNat% "AAAWq4piImRllv/LEier///////////////////////////////////////////////////////////////////////////////////////////////////////////68dPHBFE6U0uHKN5Ii7Zx///////////////////////////////////////////////////////////////////////////////////////////////////////////ao0yWU8kbZ4c8bjbHP25g"),
  Int.ofNat (wideNat% "m7LSGpxflbZSgoxvKTS5AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAE2v1jm4PcKONHY81Qh8xK"),
  -Int.ofNat (wideNat% "AAADPrah+5eJ9DoZWtL2////////////////////////////////////////////////////////////////////////////////////////////////////////////UN3peneh/3UGbGtve9CC"),
  Int.ofNat (wideNat% "E30Nkz/mY98aDO0KPlbA"),
  -Int.ofNat (wideNat% "dZvvK7A48Qd+TdoW"),
  0,
  0,
  0,
  0,
  0,
  0]
noncomputable def getLine : Sheet := fun e i => ((if e then vals1 else vals0)[i-432]?).getD 0

theorem f432 : getLine false 432 = Patch.fold 432 (patch.overlap 432) (data false) := by decide +kernel
theorem t432 : getLine true 432 = Patch.fold 432 (patch.overlap 432) (data true) := by decide +kernel
theorem line432 : patch.ready bank getLine 432 1 := Patch.one prepared f432 t432

theorem f433 : getLine false 433 = Patch.fold 433 (patch.overlap 433) (data false) := by decide +kernel
theorem t433 : getLine true 433 = Patch.fold 433 (patch.overlap 433) (data true) := by decide +kernel
theorem line433 : patch.ready bank getLine 433 1 := Patch.one prepared f433 t433

theorem f434 : getLine false 434 = Patch.fold 434 (patch.overlap 434) (data false) := by decide +kernel
theorem t434 : getLine true 434 = Patch.fold 434 (patch.overlap 434) (data true) := by decide +kernel
theorem line434 : patch.ready bank getLine 434 1 := Patch.one prepared f434 t434

theorem f435 : getLine false 435 = Patch.fold 435 (patch.overlap 435) (data false) := by decide +kernel
theorem t435 : getLine true 435 = Patch.fold 435 (patch.overlap 435) (data true) := by decide +kernel
theorem line435 : patch.ready bank getLine 435 1 := Patch.one prepared f435 t435

theorem f436 : getLine false 436 = Patch.fold 436 (patch.overlap 436) (data false) := by decide +kernel
theorem t436 : getLine true 436 = Patch.fold 436 (patch.overlap 436) (data true) := by decide +kernel
theorem line436 : patch.ready bank getLine 436 1 := Patch.one prepared f436 t436

theorem f437 : getLine false 437 = Patch.fold 437 (patch.overlap 437) (data false) := by decide +kernel
theorem t437 : getLine true 437 = Patch.fold 437 (patch.overlap 437) (data true) := by decide +kernel
theorem line437 : patch.ready bank getLine 437 1 := Patch.one prepared f437 t437

theorem f438 : getLine false 438 = Patch.fold 438 (patch.overlap 438) (data false) := by decide +kernel
theorem t438 : getLine true 438 = Patch.fold 438 (patch.overlap 438) (data true) := by decide +kernel
theorem line438 : patch.ready bank getLine 438 1 := Patch.one prepared f438 t438

theorem f439 : getLine false 439 = Patch.fold 439 (patch.overlap 439) (data false) := by decide +kernel
theorem t439 : getLine true 439 = Patch.fold 439 (patch.overlap 439) (data true) := by decide +kernel
theorem line439 : patch.ready bank getLine 439 1 := Patch.one prepared f439 t439

theorem f440 : getLine false 440 = Patch.fold 440 (patch.overlap 440) (data false) := by decide +kernel
theorem t440 : getLine true 440 = Patch.fold 440 (patch.overlap 440) (data true) := by decide +kernel
theorem line440 : patch.ready bank getLine 440 1 := Patch.one prepared f440 t440

theorem f441 : getLine false 441 = Patch.fold 441 (patch.overlap 441) (data false) := by decide +kernel
theorem t441 : getLine true 441 = Patch.fold 441 (patch.overlap 441) (data true) := by decide +kernel
theorem line441 : patch.ready bank getLine 441 1 := Patch.one prepared f441 t441

theorem f442 : getLine false 442 = Patch.fold 442 (patch.overlap 442) (data false) := by decide +kernel
theorem t442 : getLine true 442 = Patch.fold 442 (patch.overlap 442) (data true) := by decide +kernel
theorem line442 : patch.ready bank getLine 442 1 := Patch.one prepared f442 t442

theorem f443 : getLine false 443 = Patch.fold 443 (patch.overlap 443) (data false) := by decide +kernel
theorem t443 : getLine true 443 = Patch.fold 443 (patch.overlap 443) (data true) := by decide +kernel
theorem line443 : patch.ready bank getLine 443 1 := Patch.one prepared f443 t443

theorem f444 : getLine false 444 = Patch.fold 444 (patch.overlap 444) (data false) := by decide +kernel
theorem t444 : getLine true 444 = Patch.fold 444 (patch.overlap 444) (data true) := by decide +kernel
theorem line444 : patch.ready bank getLine 444 1 := Patch.one prepared f444 t444
theorem done : patch.ready bank getLine 432 13 :=
  (Patch.append (Patch.append (Patch.append line432 (Patch.append line433 line434)) (Patch.append line435 (Patch.append line436 line437))) (Patch.append (Patch.append line438 (Patch.append line439 line440)) (Patch.append (Patch.append line441 line442) (Patch.append line443 line444))))
end
end SphericalDesigns.Construction.Gram.P000.B012
