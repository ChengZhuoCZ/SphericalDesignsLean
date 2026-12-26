import Lean.Replay
import Lean.Util.Path

/-!
Optional kernel audit for the pinned Lean version, independent of the library build.
This program imports only Lean modules. It never elaborates project code, loads a
project plugin, changes a proof, or writes a module. Use a separate process per
module so the operating system can release the mapped imports after each check.

--list ROOT prints the local part of ROOT's import closure with declaration counts.
MODULE replays the declarations of MODULE in an environment with just its imports.
The columns are module, total, checked, checked theorems, unsafe or partial.
-/

open Lean

private def localModule (n : Name) : Bool :=
  [`SphericalDesigns, `FixedPointTheorems, `SpinShell, `DenseReaders].contains n.getRoot

private def listModules (root : Name) : IO Unit := do
  let env ← importModules #[{module := root}] {} (loadExts := false)
  let names := env.header.moduleNames
  unless localModule root && names.contains root do
    throw <| .userError s!"missing project root {root}"
  for n in names, data in env.header.moduleData do
    if localModule n then
      IO.println s!"{n} {data.constants.size}"

private def replayModule (mod : Name) : IO Unit := do
  unless localModule mod do throw <| .userError s!"not a project module: {mod}"
  let (data, _) ← readModuleData (← findOLean mod)
  if data.isModule then throw <| .userError s!"expected single-part olean: {mod}"
  let env ← importModules data.imports {} (trustLevel := 0) (loadExts := false)
  if env.header.moduleNames.contains mod then throw <| .userError s!"circular import: {mod}"
  let mut decls : Std.HashMap Name ConstantInfo := ∅
  let mut theorems := 0
  let mut skipped := 0
  for c in data.constants do
    if let .axiomInfo _ := c then throw <| .userError s!"project axiom: {c.name}"
    if c.isUnsafe || c.isPartial then
      skipped := skipped + 1
      continue
    if let .thmInfo _ := c then theorems := theorems + 1
    if decls.contains c.name then throw <| .userError s!"repeated declaration: {c.name}"
    decls := decls.insert c.name c
  let checked ← Environment.replay decls env
  for (n, _) in decls do
    unless checked.contains n do throw <| .userError s!"missing declaration: {n}"
  unless decls.size + skipped == data.constants.size do
    throw <| .userError s!"declaration count mismatch: {mod}"
  IO.println s!"{mod} {data.constants.size} {decls.size} {theorems} {skipped}"

def main (args : List String) : IO Unit := do
  initSearchPath (← findSysroot)
  match args with
  | ["--list", root] => listModules root.toName
  | [mod] => replayModule mod.toName
  | _ => throw <| .userError "expected --list ROOT or MODULE"
