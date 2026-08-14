# VMI Softmax IR Dump 说明

本目录保存 `fa-softmax-dn-init-rowplusone` 在 VMI 编译链路下的关键 IR dump。

原始完整日志：

```text
/home/w00965086/work/vmi_softmax_ir/mlir_after_all.log
```

下面的 10 个 `.mlir` 文件是从同一次 `--mlir-print-ir-after-all` 日志中按 pass 切分出来的。

## 文件说明

| 文件 | 对应 pass | 主要作用 |
|---|---|---|
| `01_after_expand_tile_op.mlir` | `pto-expand-tile-op` | 将原始 tileop 展开成模板调用。VMI 路径下会生成 `func.call @__pto_ptodsl_vmi_*`，但模板函数体还没有 inline 到主函数。 |
| `02_after_inline_libcall.mlir` | `pto-inline-libcall` | 将 VMI 模板函数调用 inline 进主函数。此时可以直接在主函数中看到 `pto.vmi.*` op。 |
| `03_after_vmi_loop_fusion.mlir` | `pto-vmi-loop-fusion` | 在 VMI 层做 loop fusion，把可融合的 VMI loop 合并到同一个 `scf.for` 中。 |
| `04_after_vmi_load_store_elision.mlir` | `pto-vmi-load-store-elision` | 消除融合后变成冗余的 VMI load/store，减少中间结果写回 UB 再读出的情况。 |
| `05_after_vmi_lower_unified_to_legacy.mlir` | `vmi-lower-unified-to-legacy` | 将统一形式的 VMI op lowering 成 legacy VMI op 形式，为后续 layout 和 VPTO lowering 做准备。 |
| `06_after_vmi_layout_assignment.mlir` | `vmi-layout-assignment` | 给 VMI register/mask 分配 layout，例如 `contiguous`、`lane_stride = 2`。这是决定后续底层 micro-op 形态的关键阶段之一。 |
| `07_after_vmi_layout_fold.mlir` | `vmi-layout-fold` | 折叠布局相关的冗余转换，例如可以消除的 `ensure_layout` 或等价 layout materialization。 |
| `08_after_flatten_fusion_region.mlir` | `pto-flatten-fusion-region` | 去掉 `pto.fusion_region` 包装，将 region 内部的 VMI IR 拉平到外层函数。 |
| `09_after_vmi_to_vpto.mlir` | `vmi-to-vpto` | 将 VMI op lowering 成 VPTO micro-op，例如 `pto.vlds`、`pto.vmax`、`pto.vmul`、`pto.vexp`、`pto.vcvt`、`pto.vsts`。这是观察最终 VF 形态最重要的 IR。 |
| `10_after_loop_invariant_code_motion.mlir` | `loop-invariant-code-motion` | 做循环不变量外提。loop 内不依赖 induction variable 的常量、mask、broadcast 等可能被提到 loop 外。 |

## 简化编译链路

```text
tileop
  -> template call
  -> inline 成 VMI IR
  -> VMI loop fusion
  -> VMI load/store 消除
  -> VMI layout assignment/fold
  -> flatten fusion region
  -> VMI lowering 到 VPTO micro-op
  -> 通用循环优化
```

## 建议优先查看

如果只想快速理解 VMI 链路，优先看这三个文件：

```text
01_after_expand_tile_op.mlir      # tileop 到 VMI 模板调用
03_after_vmi_loop_fusion.mlir     # VMI 层融合结果
09_after_vmi_to_vpto.mlir         # 最终 VPTO micro-op 形态
```
