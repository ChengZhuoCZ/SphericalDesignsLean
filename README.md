# Equal-weight spherical designs with exactly (t + 1)² points

For every integer $t \geq 1$, the theorem gives a set of exactly $(t+1)^2$ distinct points on the unit sphere in three dimensions. The average of every real polynomial of total degree at most $t$ over that **same set** equals its normalized surface integral.

**Lean 4.24.0 · Mathlib v4.24.0.** Start with the [statement](project/SphericalDesigns/Statement.lean), [main proof](project/SphericalDesigns/MainTheorem.lean) and [manuscript correspondence](project/Docs/Manuscript.md). The public theorem is `SphericalDesigns.equal_weight_spherical_designs`. The proof covers degrees 1–9, 10–125, 126–998 and 999 onwards.

## Reading and checking the proof

The Git tree is a reading copy with 23,034 Lean files. **A plain clone cannot build the theorem.** The [4,499 omitted modules](omitted.txt) contain large data and proof inputs. The complete archive includes all 27,533 Lean files. GitHub's automatic source ZIP contains only the reading copy.

| Check | Saved evidence |
| --- | --- |
| Exact statement and integrability | [Statement](project/Docs/CheckStatement.txt) · [Integrability](project/Docs/CheckIntegrability.txt) |
| Axioms of the main theorem | [Audit](project/Docs/AuditMain.txt) lists only `propext`, `Classical.choice` and `Quot.sound` for the main theorem |
| Kernel replay | [Method](project/Docs/Replay.md) · [Module results](project/Docs/Replay.txt) · [Auxiliary declarations](project/Docs/ReplayAux.txt) |
| Default build | [Recorded build after replay](project/Docs/BuildAfterReplay.txt) · [Source manifest](project/Docs/LeanSources.sha256) |

These are saved results from the proof project. The audit covers the theorem's dependency graph. Additional experimental modules are included for reference.

## Restore the full project

Use Python 3.9+ and curl. The [release](https://github.com/ChengZhuoCZ/SphericalDesignsLean/releases/tag/v1.0.0) contains 52 binary slices of one ZIP, numbered 001–052. The download is 51,576,002,194 bytes. Allow **at least 180 GiB** for volumes, joined ZIP and extracted sources, plus several hundred GiB for a full build.

```bash
git clone https://github.com/ChengZhuoCZ/SphericalDesignsLean.git
cd SphericalDesignsLean
python3 restore.py
cd restored/project
ulimit -Sn 65536
export LEAN_NUM_THREADS=2
lean --version
lake exe cache get
lake build
lake env lean -s 196608 Docs/CheckStatement.lean
lake env lean -s 196608 Docs/AuditMain.lean
```

The script checks the [volume and ZIP hashes](SHA256SUMS) and the Lean source manifest before moving the restored project into place. Rerun after an interrupted download. For offline use, put the numbered volumes or the verified ZIP in `restored/` and run `python3 restore.py --offline`. Install Lean via [elan](https://github.com/leanprover/elan) before building. Full verification may take days.

## 中文说明

本仓库给出球面等权设计存在性定理的 Lean 形式化。对每个整数 $t\ge 1$，单位二球面上存在恰好 $(t+1)^2$ 个互异点，可对总次数不超过 $t$ 的所有三元实多项式精确等权积分。

[工程说明](project/README.md) · [论文与证明路线对照](project/Docs/Manuscript.md) · [开发与核验记录](project/Docs/PROGRESS.md)

**直接克隆仅适合阅读。** 完整构建请使用上面的恢复命令。分卷是同一个 ZIP 的连续片段，不能分别解压。原工程文档中的 `.work/`、历史快照和工作区外部材料未随本版本发布，请使用“在全新环境复现”一节。
