# 逐模块内核复核

[Replay.lean](Replay.lean) 用 Lean 4.24 自带的 `Lean.Environment.replay` 复核已经构建的本地声明。此程序不属于证明库，主定理及库内任何证明都不引用它。基本验收见 [构建命令](../README.md)、[命题核对](CheckStatement.lean) 和 [公理查询](AuditMain.lean)。

## 核验结果

**2026-12-25 07:59 UTC 全部通过。** [完整表](Replay.txt) 按模块名排序。重新在 Lean 中提取默认入口的导入清单后，清单与表的前两列完全相同。每个模块恰有一条成功记录。另计的 101 个编译实现与[独立名单](ReplayAux.txt)按模块逐项相符。定理总数与[全部本地定理的公理查询](ProofDependencies.txt)相同。

下表按实际模块名前缀汇总，省略前缀 `SphericalDesigns.`。这里的范围含默认入口的全部本地导入。未导入的试算文件不在表中。归类依据是模块名，和运行时按资源需要划分的批次不同。

| 模块 | 文件数 | 总声明 | 重放声明 | 其中定理 | 单列实现 |
|---|---:|---:|---:|---:|---:|
| `Dense.Inputs` | 1746 | 909126 | 909126 | 903888 | 0 |
| `Dense.Charts` | 873 | 18333 | 18333 | 17460 | 0 |
| `Orbits` | 4464 | 28160 | 28153 | 27468 | 7 |
| `Gram` | 1664 | 226133 | 226130 | 218671 | 3 |
| `Triangle` | 2348 | 238380 | 238380 | 238224 | 0 |
| `WindTail` | 81 | 817 | 815 | 724 | 2 |
| 其余本地模块 | 7742 | 132074 | 131985 | 103604 | 89 |
| 合计 | 18918 | 1553023 | 1552922 | 1510039 | 101 |

在 `WindTail` 中，`CapLedger` 重放了 11 个声明，其中 10 条定理，`NativeCapSum` 重放了 14 条定理。`MainTheorem` 重放了 11 条定理。总入口 `SphericalDesigns.lean` 只有导入，自身的声明数为零。

唯一一次分批重放报错涉及 9 个投影模块，在增大主线程栈后全部复核成功。原批次成功的 721 项与补验成功的 9 项恰好覆盖该批次清单中的 730 项，见[过程记录](PROGRESS.md)。上表没有把失败或试运行的输出计入总数。

## 核验方式

1. 在默认构建完成后，从 Lean 导入环境的 `header.moduleNames` 与 `header.moduleData` 取得实际导入的模块及其声明数量。保留包内四个库根 `SphericalDesigns`、`FixedPointTheorems`、`SpinShell` 和 `DenseReaders`。本次清单有 18918 个模块，含默认入口本身。锁定的 Mathlib、Lean 和其他外部依赖作为基础库。
2. 每个模块单独启动一个 Lean 进程。按该模块的直接导入建立环境，使用 `trustLevel := 0` 和 `loadExts := false`，核对被检查模块本身尚未导入。从其单文件 `.olean` 读取声明，检查是否含有项目公理或重复声明。重放过程中不运行项目的命令扩展、证明策略、数据读取器或搜索程序。
3. 按照 Lean 的重放接口，筛去 `isUnsafe` 或 `isPartial` 的非逻辑实现，单独计数。例如 Lean 为递归函数生成的 `_unsafe_rec` 是一个实现细节，逻辑函数本身仍要检查。其余声明按依赖顺序重新送交 Lean 内核。归纳类型的构造子与递归原理和内核产生的版本逐一比较。程序核对所有预期名字都出现在结果中。
4. 按模块名和声明数核对最终输出，确保清单中每个模块都恰好处理一次。输出的五列依次为模块名、声明数、重放数、其中定理数、单列的实现数。第三列与第五列之和等于第二列。因每个模块使用已构建的上游环境，需把各项都核完才能报告整个项目通过。

[ReplayAux.lean](ReplayAux.lean) 另行检查默认根导入的全部本地声明。对重放接口单列的每个实现，该程序核对名字以 `._unsafe_rec` 结尾、标记为 `partial` 且未标记为 `unsafe`，并在同一个模块中找出对应的普通定义。对应的定义必须不是 `partial` 或 `unsafe`。[101 项名单](ReplayAux.txt) 涉及 70 个模块。这个程序同时扫描项目公理声明。

这是同一版本 Lean 内核的二次检查。它不使用另一套逻辑内核，也没有重新构建 Mathlib。第一次从源编译检查了输入、展开后的项和候选证书，重放检查这些项在编译产物中的表示。公理查询另行检查主定理实际使用的公理。文件散列只用于识别文件。

## 检查实际引用的证明

[ProofDependencies.lean](ProofDependencies.lean) 只导入 Lean 的公理查询和路径工具。执行时以 `loadExts := false` 读入默认入口，在内核环境中调用 `Lean.CollectAxioms.collect`，这是 `#print axioms` 使用的遍历。程序保留已访问的名字集合，检查以下两项。

1. 从 `equal_weight_spherical_designs` 出发，按声明的类型、值和归纳类型的构造子递归访问。检查低次的每个结果、中段的各组证书、每条具名行区间定理、统一段 25 格的结果、两个极区文件中的关键引理、带符号扣减、双端合并和不动点定理均被访问。若所访问的本地声明中有 `unsafe` 或 `partial` 则报错。
2. 再以默认入口中所有本地定理为起点继续遍历，合并检查公理依赖。程序检查每个被访问的名字在内核环境中都有对应声明。两次得到的公理集合都必须恰为 `propext`、`Classical.choice`、`Quot.sound`。

[实际输出](ProofDependencies.txt) 显示，整数主定理的依赖涉及 13471 个本地模块中的 1480740 个声明，含 1447013 条定理。第二次遍历以 1510039 条本地定理为起点。这里的“引用”包括类型和证明项中的间接引用，不能据此断言每个引理都是不可替代的。模块重放还会检查未被主定理引用的其他声明。

从工程根目录配置环境并完成默认构建后可独立运行这项查询。

```bash
ulimit -Ss 262144
export LEAN_NUM_THREADS=1
lake env lean -s 196608 --run Docs/ProofDependencies.lean
```

## 复现

先在工程目录按 [README](../README.md) 配置环境并完成 `lake build`。可单独重放任意一个模块。

注意 Linux 进程的主线程栈也需要足够大。`lean -s 196608` 设置的是 Lean 工作线程的栈，不能替代 `ulimit -Ss 262144`。本机默认主线程栈为 8192 KiB，曾在重放 `Projector.Checks.V00` 的前九个模块时报出 `(kernel) deep recursion detected`。调高主线程栈上限后，相同的九个模块全部通过。

```bash
ulimit -Ss 262144
export LEAN_NUM_THREADS=1
lake env lean -s 196608 --run Docs/Replay.lean SphericalDesigns.WindTail.CapLedger
lake env lean -s 196608 --run Docs/Replay.lean SphericalDesigns.WindTail.NativeCapSum
lake env lean -s 196608 --run Docs/Replay.lean SphericalDesigns.MainTheorem
```

全量复核可在 Linux 下使用 Bash 和 GNU xargs。这里每次同时运行两个模块，便于控制内存。实际并发数可随设备调整。矩阵模块单项需要数 GiB 内存，全量重放可能耗时数天。结果顺序随并发而变，核对时按行排序。

```bash
set -euo pipefail
ulimit -Sn 65536
ulimit -Ss 262144
export LEAN_NUM_THREADS=1
out=$(mktemp -d .lake/replay.XXXXXXXX)
lake env lean -s 196608 --run Docs/Replay.lean --list SphericalDesigns > "$out/plan"
cut -d ' ' -f 1 "$out/plan" |
  lake env xargs -n 1 -P 2 lean -s 196608 --run Docs/Replay.lean > "$out/checked"
LC_ALL=C sort "$out/plan" > "$out/expected"
cut -d ' ' -f 1,2 "$out/checked" | LC_ALL=C sort > "$out/actual"
diff -u "$out/expected" "$out/actual"
LC_ALL=C sort "$out/checked" | diff -u Docs/Replay.txt -
lake env lean -s 196608 --run Docs/ReplayAux.lean > "$out/companions"
awk '$5 != 0 {print $1, $5}' "$out/checked" | LC_ALL=C sort > "$out/omitted"
awk '{n[$1]++} END {for (m in n) print m, n[m]}' "$out/companions" |
  LC_ALL=C sort > "$out/implementationCounts"
diff -u "$out/omitted" "$out/implementationCounts"
diff -u <(LC_ALL=C sort Docs/ReplayAux.txt) <(LC_ALL=C sort "$out/companions")
awk 'NF != 5 || $2 != $3 + $5 || $4 > $3 {bad=1}
     {a+=$2; b+=$3; c+=$4; d+=$5}
     END {print NR, a, b, c, d; exit bad}' "$out/checked"
```

某一项报错或进程中断时，可以用上面的单模块命令单独复查。应保留命令的退出状态和错误输出。请勿将一部分模块成功或仅有输出文件视为全部通过。

## 按文件时间另行核对的 265 个模块

本次从源分批构建时，有 265 个本地模块的源码最后写入时间晚于各自的 `.olean` 生成时间。默认构建完成后，`lake --rehash --no-build build` 已重新计算散列，报告构建产物为最新。为进一步核对，本次对[这些模块](Recompile.txt)逐一调用 Lean 直接编译当前源码，沿用已构建的依赖，不传递历史 `--setup` 文件。新结果单独存放。所有 265 个新 `.olean` 均与原构建相应文件逐字节相同。此处只对本机、同版本、同依赖下的两份输出作比较，不要求不同平台的二进制文件相同。

以下命令使用 Bash。先在项目目录完成默认构建，再按记录中的模块名重新生成和比较。

```bash
set -euo pipefail
ulimit -Sn 65536
ulimit -Ss 262144
export LEAN_NUM_THREADS=1
out=$(mktemp -d .lake/recompile.XXXXXXXX)
export out
lake env xargs -n 1 -P 2 bash -c '
  set -eu
  f=${1//./\/}
  mkdir -p "$out/$(dirname "$f")"
  lean -s 196608 "$f.lean" -o "$out/$f.olean"
  cmp "$out/$f.olean" ".lake/build/lib/lean/$f.olean"
' recompile < Docs/Recompile.txt
```

## 关键文件另行重编

另在单独输出目录验证了八个模块。按下列顺序保留其他本地模块的 `.olean` 链接，把这八个位置留空，将该目录放在 `LEAN_PATH` 最前。依次用 `lean -s 196608 "$file.lean" -o "$out/$file.olean"` 写出结果，并与默认构建输出逐一比较。

1. [CapLedger](../SphericalDesigns/WindTail/CapLedger.lean) 和 [NativeCapSum](../SphericalDesigns/WindTail/NativeCapSum.lean)
2. [Through125](../SphericalDesigns/Orbits/Through125.lean)、[Conclusion](../SphericalDesigns/Dense/Conclusion.lean) 和 [allFinite](../SphericalDesigns/Dense/allFinite.lean)
3. [UniformConclusion](../SphericalDesigns/UniformConclusion.lean)、[MainTheorem](../SphericalDesigns/MainTheorem.lean) 和 [SphericalDesigns](../SphericalDesigns.lean)

这八个新文件与原 `.olean` 逐字节相同。用新输出再检查 [CheckStatement](CheckStatement.lean)，结果与之前的[输出](CheckStatement.txt)一致。两个极区文件内的四项 `#print axioms` 另存为 [AuditCaps.txt](AuditCaps.txt)。其中 `original954_upper` 针对旧网格，统一段使用的是一般的 `signed_cap_sum`。

在已有默认构建上，可单独查看两个文件当前源码中的查询。

```bash
lake env lean -s 196608 SphericalDesigns/WindTail/CapLedger.lean
lake env lean -s 196608 SphericalDesigns/WindTail/NativeCapSum.lean
```
