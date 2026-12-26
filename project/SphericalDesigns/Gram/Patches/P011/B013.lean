import SphericalDesigns.Gram.Patches.P011.Inputs

namespace SphericalDesigns.Construction.Gram.P011.B013
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false
noncomputable def vals0 : Array ℤ := #[
  -Int.ofNat (wideNat% "AAACHuOk/MFEkcUYBuTCKorF//////////////////////////////////////////////////////////////////////////////////////////////////////////17HXHgjhAg3SRbgGTELTUs/////////////////////////////////////////////////////////////////////////////////////////////////////////+r19U6jnao2Z1f0Hgj/jBW0/////////////////////////////////////////////////////////////////////////////////////////////////////////2vFmXJZv8Lxd4tb8drCRKEm/////////////////////////////////////////////////////////////////////////////////////////////////////////AJeCCJ9Vyah9ZXFPKhoYqUh////////////////////////////////////////////////////////////////////////////////////////////////////////5NEh721NJJTa8QkGSI5admoc"),
  -Int.ofNat (wideNat% "AcAGkT7uLbRpquCp//////////////////////////////////////////////////////////////////////////////////////////////////////////+Z0VW6LEQwTqyqo86Ioj7E//////////////////////////////////////////////////////////////////////////////////////////////////////////0Q2c6iyvdNpMO3HxUr7RcK/////////////////////////////////////////////////////////////////////////////////////////////////////////+qCTCSGhXb94yeEsPIoJ8jw/////////////////////////////////////////////////////////////////////////////////////////////////////////2qLrh+Li0kiSQzMERMbSAGF////////////////////////////////////////////////////////////////////////////////////////////////////////+/9vo4CXtIWd6CEhAkhIYEhr"),
  -Int.ofNat (wideNat% "UfVPFOEM6bP8T9DeI7Ak//////////////////////////////////////////////////////////////////////////////////////////////////////////+hXs8Ik0z3MYGe9hZizU5O//////////////////////////////////////////////////////////////////////////////////////////////////////////zpZKaMVWdgbYW5drMgNCIn/////////////////////////////////////////////////////////////////////////////////////////////////////////+o9nJxTnkuOCUCsrSZqykFs/////////////////////////////////////////////////////////////////////////////////////////////////////////2oFdUGtfA/JCtQo2SjPG6ug"),
  -Int.ofNat (wideNat% "AEgm9wwOZhqR6tMj///////////////////////////////////////////////////////////////////////////////////////////////////////////xF8kuXLh4uB/TI8HG7Ru8//////////////////////////////////////////////////////////////////////////////////////////////////////////+SdEjoWORuwXiYWPZkPU5M//////////////////////////////////////////////////////////////////////////////////////////////////////////zdih7ybgyEo1Yqr9+gmIy1/////////////////////////////////////////////////////////////////////////////////////////////////////////+ozM5KnBJQSxHrmxk19b2mT"),
  -Int.ofNat (wideNat% "DDjeQxbFwVa4fx4TCJPC///////////////////////////////////////////////////////////////////////////////////////////////////////////yRsIuUyHPN/YoE11AlDrH//////////////////////////////////////////////////////////////////////////////////////////////////////////+NTqpLLQpGijXPnhZyJp5+//////////////////////////////////////////////////////////////////////////////////////////////////////////zX3b9xOaMjVPi86D3QBzFy"),
  -Int.ofNat (wideNat% "AAt0rG4PU3WpUu96///////////////////////////////////////////////////////////////////////////////////////////////////////////92y81U/hi3bSmOJNGQhKs///////////////////////////////////////////////////////////////////////////////////////////////////////////wQEujnWdLY+Wfy1ZlIAys//////////////////////////////////////////////////////////////////////////////////////////////////////////+MnrMrQkF06osJPr5eVU+5"),
  -Int.ofNat (wideNat% "Acw0+nKrJmCPg3d+XfGY///////////////////////////////////////////////////////////////////////////////////////////////////////////+DZtyFJI4L7eFSftLHeEi///////////////////////////////////////////////////////////////////////////////////////////////////////////vuTebxwKzcIk49eN8qNB5"),
  -Int.ofNat (wideNat% "AAHL54hKcWs3wQbX////////////////////////////////////////////////////////////////////////////////////////////////////////////tQtRBm7lDTdy0tBnSvuY///////////////////////////////////////////////////////////////////////////////////////////////////////////92eSnMh4X7dJ5s/YhQKYH"),
  -Int.ofNat (wideNat% "AD/XJ67phskmTPMUu9BU////////////////////////////////////////////////////////////////////////////////////////////////////////////xIZFS5QNzZPA0/t3zLUZ"),
  -Int.ofNat (wideNat% "AABHdAIQRwtogLt2////////////////////////////////////////////////////////////////////////////////////////////////////////////9dIR2kHG9jGhr5OYqij0"),
  -Int.ofNat (wideNat% "AAiRjCjYpniBOog83y19"),
  -Int.ofNat (wideNat% "AAAKNIYL38oofirG")]
noncomputable def vals1 : Array ℤ := #[
  -Int.ofNat (wideNat% "ALT69/6N+vPqE8nPXtPg///////////////////////////////////////////////////////////////////////////////////////////////////////////+LmUyVquofjBKMrxR3TCP///////////////////////////////////////////////////////////////////////////////////////////////////////////x1smZ8rXnArIPPvN1rgHT"),
  Int.ofNat (wideNat% "Ro2TZ89HYJW/vbtUSnl8AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB5bne89/xui1r5dyj3NID"),
  -Int.ofNat (wideNat% "ABnmjcRvAiy5bT/rgLYu////////////////////////////////////////////////////////////////////////////////////////////////////////////xG5Mwj7nl44Kusx+o5TA"),
  Int.ofNat (wideNat% "CjhTX5badxKox8eS3qse"),
  -Int.ofNat (wideNat% "AAOtAvtSarUZKAXKJbGI"),
  0,
  0,
  0,
  0,
  0,
  0,
  0]
noncomputable def getLine : Sheet := fun e i => ((if e then vals1 else vals0)[i-468]?).getD 0

theorem f468 : getLine false 468 = Patch.fold 468 (patch.overlap 468) (data false) := by decide +kernel
theorem t468 : getLine true 468 = Patch.fold 468 (patch.overlap 468) (data true) := by decide +kernel
theorem line468 : patch.ready bank getLine 468 1 := Patch.one prepared f468 t468

theorem f469 : getLine false 469 = Patch.fold 469 (patch.overlap 469) (data false) := by decide +kernel
theorem t469 : getLine true 469 = Patch.fold 469 (patch.overlap 469) (data true) := by decide +kernel
theorem line469 : patch.ready bank getLine 469 1 := Patch.one prepared f469 t469

theorem f470 : getLine false 470 = Patch.fold 470 (patch.overlap 470) (data false) := by decide +kernel
theorem t470 : getLine true 470 = Patch.fold 470 (patch.overlap 470) (data true) := by decide +kernel
theorem line470 : patch.ready bank getLine 470 1 := Patch.one prepared f470 t470

theorem f471 : getLine false 471 = Patch.fold 471 (patch.overlap 471) (data false) := by decide +kernel
theorem t471 : getLine true 471 = Patch.fold 471 (patch.overlap 471) (data true) := by decide +kernel
theorem line471 : patch.ready bank getLine 471 1 := Patch.one prepared f471 t471

theorem f472 : getLine false 472 = Patch.fold 472 (patch.overlap 472) (data false) := by decide +kernel
theorem t472 : getLine true 472 = Patch.fold 472 (patch.overlap 472) (data true) := by decide +kernel
theorem line472 : patch.ready bank getLine 472 1 := Patch.one prepared f472 t472

theorem f473 : getLine false 473 = Patch.fold 473 (patch.overlap 473) (data false) := by decide +kernel
theorem t473 : getLine true 473 = Patch.fold 473 (patch.overlap 473) (data true) := by decide +kernel
theorem line473 : patch.ready bank getLine 473 1 := Patch.one prepared f473 t473

theorem f474 : getLine false 474 = Patch.fold 474 (patch.overlap 474) (data false) := by decide +kernel
theorem t474 : getLine true 474 = Patch.fold 474 (patch.overlap 474) (data true) := by decide +kernel
theorem line474 : patch.ready bank getLine 474 1 := Patch.one prepared f474 t474

theorem f475 : getLine false 475 = Patch.fold 475 (patch.overlap 475) (data false) := by decide +kernel
theorem t475 : getLine true 475 = Patch.fold 475 (patch.overlap 475) (data true) := by decide +kernel
theorem line475 : patch.ready bank getLine 475 1 := Patch.one prepared f475 t475

theorem f476 : getLine false 476 = Patch.fold 476 (patch.overlap 476) (data false) := by decide +kernel
theorem t476 : getLine true 476 = Patch.fold 476 (patch.overlap 476) (data true) := by decide +kernel
theorem line476 : patch.ready bank getLine 476 1 := Patch.one prepared f476 t476

theorem f477 : getLine false 477 = Patch.fold 477 (patch.overlap 477) (data false) := by decide +kernel
theorem t477 : getLine true 477 = Patch.fold 477 (patch.overlap 477) (data true) := by decide +kernel
theorem line477 : patch.ready bank getLine 477 1 := Patch.one prepared f477 t477

theorem f478 : getLine false 478 = Patch.fold 478 (patch.overlap 478) (data false) := by decide +kernel
theorem t478 : getLine true 478 = Patch.fold 478 (patch.overlap 478) (data true) := by decide +kernel
theorem line478 : patch.ready bank getLine 478 1 := Patch.one prepared f478 t478

theorem f479 : getLine false 479 = Patch.fold 479 (patch.overlap 479) (data false) := by decide +kernel
theorem t479 : getLine true 479 = Patch.fold 479 (patch.overlap 479) (data true) := by decide +kernel
theorem line479 : patch.ready bank getLine 479 1 := Patch.one prepared f479 t479
theorem done : patch.ready bank getLine 468 12 :=
  (Patch.append (Patch.append (Patch.append line468 (Patch.append line469 line470)) (Patch.append line471 (Patch.append line472 line473))) (Patch.append (Patch.append line474 (Patch.append line475 line476)) (Patch.append line477 (Patch.append line478 line479))))
end
end SphericalDesigns.Construction.Gram.P011.B013
